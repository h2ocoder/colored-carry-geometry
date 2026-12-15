# When is a prime visit unavoidable?

[Previous upper bound](Mixed-341.md) · [Separate visits to 11 and 31](Avoiding-341.md) · [Small-prime reduction](Small-prime-dichotomy.md) · [Rank near a record](Record-rank.md)

Use the odd Collatz map on positive integers, with starting value
$x_0=X>1$, and write $2^{e_i}x_{i+1}=3x_i+1$. A visit to 341
means that 11 and 31 divide the **same** odd state. A visit to
either prime is a different event. The distinction changes how
large an excursion can avoid all visits.

| Event avoided, including at the start | If $X\le x_j\le R X$, the event is forced | Arbitrarily long strict above-start paths avoiding the event |
|---|---|---|
| $341\mid x_j$ | $R=2.003$, by step **11,125**, sharp | See next row |
| $341\mid x_j$ | $R=2.003910$, by step **82,346** | $R=2.003920$ |
| $11\mid x_j$ or $31\mid x_j$ | $R=2.453355$, by step **95,596** | $R=2.453365$ |

The first two rows are proved below. The third is proved in
[the companion note](Avoiding-341.md). For example, a nontrivial
cycle with maximum at most $2.003910$ times its minimum has a
multiple of 341. Start it at its minimum and repeat as necessary.
For an escaping path one can also start at its global minimum,
but the size condition may fail.

**Without an excursion restriction**, every nontrivial positive
cycle or infinite nonrepeating path must have infinitely many
positions satisfying at least one of

$$
\boxed{\,x_i\equiv5\pmod 8\quad\text{or}\quad
\gcd(x_i,5\cdot7\cdot11\cdot13\cdot17\cdot19\cdot23\cdot31)>1.\,} \tag{1}
$$

In a cycle we count positions on the repeated path. The binary
alternative is exactly $e_i\ge3$. If that alternative occurs only
finitely often, some **one** of the eight primes must recur
infinitely often. Section 3 gives a quantitative version.

These are computer-assisted results for necessary conditions.
Section 4 shows why neither a fixed list of primes nor arbitrarily
long finite prefixes by themselves can force the contradiction we
seek. No claim of novelty or formal verification is made.

## How 45 led to this question

The [prime-index chain](Prime-index-carries.md) begins
$2,3,5,11,31$. For example, the fifth prime is 11 and the
eleventh is 31. Try replacing two copies of $p$ by the prime
at position $p$. That rule sends $45=3^2\cdot5$ to $25=5^2$
and then to 11. Apply one odd Collatz step to each number separately.

| Start | After multiplying by 3 and adding 1 | After removing all factors of 2 |
|---:|---:|---:|
| 45 | 136 | 17 |
| 25 | 76 | 19 |
| 11 | 34 | 17 |

The three numbers have the same final product under the replacement
rule. They have different Collatz successors. The ends meet because
$136=4\cdot34$, and we can say exactly how special that meeting is.

**Scaling lemma.** Fix odd positive integers $A>B$. For an odd
multiplier $a\ge3$, a sign $b\in\{-1,1\}$ and an odd positive
scale $m$, suppose $Am$ and $Bm$ have the same next odd value under
$ax+b$. Then $A,B$ uniquely determine the sign $b$ and the product
$t=am$, if a solution exists.

Indeed $(At+b)/(Bt+b)$ must be a power of two. Its ratio to $A/B$ is
$(1+b/(At))/(1+b/(Bt))$. For the plus sign this is strictly between
$3/4$ and 1, and for the minus sign it is strictly between 1 and $3/2$.
The open interval $(3A/(4B),3A/(2B))$ contains at most one power of
two, as its endpoints have ratio two. The position of that power
relative to $A/B$ fixes the sign. If the power is $q$, the equation
$(A-qB)t=(q-1)b$ determines $t$.

For 45 and 11 the power is 4. Hence $t=3b$, which forces
$a=3,b=1,m=1$. Even scaling both starts by the same odd number
greater than one destroys their one-step meeting. This leaves open
meetings after more steps.

The useful question for a cycle is what has to **come back**.
Every factor of a state must eventually reappear if that state
repeats. The [two-step return test](Prime-chain-transfers.md) shows
how halvings constrain this. We chose the neighbors 11 and 31 as
a concrete test pair. Their indices motivate the choice. The proofs
use their arithmetic as divisors. The [cycle bound](Mixed-341.md)
limits joint visits. This note asks when joint visits are forced.
One forced visit and a limit on the frequency can both hold.

## 1. A sharp first visit to 341

[Exact checker](../experiments/forced_341.py) · [Output](../experiments/forced_341_results.json)

Let $T=10^{11}$. The small-start check in
[Avoiding 341](Avoiding-341.md#excluding-all-small-integer-starts)
shows that for $3\le X<T$ the first exit from even the larger band
$[X,2.453355X]$ occurs by step 28. The checker reruns this argument.

Take $X\ge T$, $R=2003/1000$, and assume $X\le x_i\le RX$
through the step under consideration. The only possible digits
are 1 and 2, since $(3RX+1)/8<X$. Let $E_j$ be the prefix sum
of the first $j$ digits. Iterating the recurrence gives

$$
\frac{x_j}{X}
 =\frac{3^j}{2^{E_j}}
 \left(1+\frac{1}{3X}\sum_{i<j}\frac{2^{E_i}}{3^i}\right).
$$

For the finite test we use

$$
1-\frac{j}{3T}\le\frac{3^j}{2^{E_j}}\le R. \tag{2}
$$

The upper bound follows at once. For the lower bound, multiply
the step ratios. The product of all factors $1+1/(3x_i)$ through
step $j$ is at most $(1+1/(3T))^j$. Use $x_j/X\ge1$ and
$(1+u)^{-j}\ge 1-ju$ for $u\ge0$.

At step zero keep $(0,r)$ for $1\le r\le340$. At each layer replace
$(E,r)$ by all possible

$$
\left(E+e,\ (3r+1)2^{-e}\bmod341\right),\qquad e\in\{1,2\},
$$

subject to (2) at the new step, discarding zero residues.
All computations use integer comparisons. Merging identical pairs
preserves the search because these tests use only the layer and the
pair. The layer at step **11,124** contains just $(17631,227)$. The first empty layer is **11,125**.

### Why one fewer step fails

The checker recovers a surviving digit string of length 11,124
using predecessor pointers. It starts at residue 154, uses 17,631
halvings, and ends at residue 227. Since $3\cdot227+1=682$,
the next state is a multiple of 341 for every next division count.
Append one halving.

For a proposed word of length $s$, put $N=E_s$ and
$C=\sum_{i<s}3^{s-1-i}2^{E_i}$. To realize its digits choose

$$
X\equiv (2^N-C)(3^s)^{-1}\pmod{2^{N+1}},\qquad
X\equiv154\pmod{341}.
$$

The congruences are compatible. The first makes the last quotient
an odd integer. Backwards, all preceding quotients are odd rationals
with odd denominators. Forwards, they have power-of-two denominators.
They are therefore odd integers with the exact advertised exponents.
The checker independently follows a 17,642-bit solution and checks
every state. The entire path through step 11,125 stays in the band,
strictly above the start after time zero. Its **first** visit is
at the last step. The code reconstructs the full start, with a digest
in the output for comparison.

## 2. How much more room defeats a uniform first-hit bound?

Define $R_{341}$ as the infimum of $R$ for which arbitrarily long
positive odd integer paths avoid multiples of 341 and satisfy
$X<x_j\le RX$ after their start. The start can vary. We obtain

$$
\boxed{2.003910\le R_{341}\le 2.003919.} \tag{3}
$$

For the lower bound set $K=82346$. For all $j\le K$, multiplication
of the step ratios gives the unconditional necessary lower bound
$3^j/2^{E_j}\ge(1+1/(3T))^{-j}\ge1-K/(3T)$ on a band above $X$.
Use this lower bound and $R=2.003910$ in the same residue test.
The first empty layer is $K$. The same check of smaller starts
applies. In particular the lower endpoint itself fails.

For the upper bound put $\alpha=\log_2 3$ and

$$
d=31867\alpha-50508>0,\quad c=24727-15601\alpha>0,\quad
U=2.003919.
$$

Requiring a nonzero residue, rather than a unit, allows the
checker to construct two words from residue 239 back to itself
modulo 341, never hitting zero.

| Word | Odd steps | Halvings | Bounds for every prefix multiplier $3^j/2^{E_j}$ |
|---|---:|---:|---|
| $A$ | 31,867 | 50,508 | $[1,U2^{-c}]$ |
| $B$ | 15,601 | 24,727 | $[2^{-c},U2^{-c-d}]$ |

The checker reconstructs both words by the same finite recurrence
with the stated prefix bounds. It independently replays every digit
of the resulting words. The endpoints of all the tests are rational.

Start with discrepancy $z=0$. At a word boundary choose $A$ if
$z<c$, adding $d$, and choose $B$ otherwise, subtracting $c$.
The boundary values stay in $[0,c+d)$. The table then puts every
prefix multiplier, including inside words, in $[1,U]$. At positive
times neither endpoint is attained. The lower equality would say
$3^j=2^{E_j}$, and the upper endpoint is not dyadic.

For any desired finite length take this prefix and impose the
binary congruence from §1 together with $X\equiv239\bmod341$.
This leaves arbitrarily large representatives. The additive
correction in the affine formula tends to zero as $X$ grows at
this fixed length. Thus the strict inequalities hold for sufficiently
large representatives. This proves (3). It gives no fixed start
realizing all lengths.

## 3. A finite prime set and a binary alternative, with no size restriction

[Graph checker](../experiments/forced_small_primes.py) · [Output](../experiments/forced_small_primes_results.json)

Put $P=1,152,646,495$, the product in (1). Consider any string of
$t$ steps with digits 1 or 2 and with all $t+1$ states coprime to $P$.
The following statement even holds when we only enforce the recurrence
on residues modulo $P$.

**The string decomposes into at most nine constant pieces plus at
most 1,349 other individual digits.** The other digits may be
interspersed. A separate count bounds the total number of runs
of equal digits by 1,353. The constants are upper bounds.

For intuition, modulo 5 a state 3 is immediately followed by zero.
The two mixed choices left in a loop can be described by blocks
$(1,1)$ and $(2)$. Adding the prime 7 splits those into two
possibilities. See [the hand calculation](Small-prime-dichotomy.md).
We extend this process by retaining only the components where there
is a choice of how to continue indefinitely.

### Exact graph decomposition

Begin with one vertex and two self-loops labeled 1 and 2.
For each new prime $p$ replace each vertex $v$ by $(v,r)$,
$1\le r<p$. An old edge $v\to w$ with digit $e$ induces an edge

$$
(v,r)\longrightarrow(w,(3r+1)2^{-e}\bmod p)
$$

unless its new residue is zero. Split the graph into strongly
connected components. Any path traverses them without returning
to one it left. Edges between components contribute one digit each.

A singleton without an internal edge contributes no internal digits.
A component that is a simple directed cycle contributes part of a
periodic word. Record that word and stop expanding that component.
All other components need the next prime. It is safe to process
them separately, since every path within a component still has
to survive its lift at the next prime. Ignoring compatibility across
different components can only enlarge our bounds.

| New prime | Vertices examined | Simple cycles | Branching components | Vertices retained |
|---:|---:|---:|---:|---:|
| 5 | 4 | 1 | 1 | 2 |
| 7 | 12 | 1 | 2 | 6 |
| 11 | 60 | 1 | 2 | 33 |
| 13 | 396 | 2 | 4 | 196 |
| 17 | 3,136 | 8 | 2 | 830 |
| 19 | 14,940 | 3 | 3 | 6,822 |
| 23 | 150,084 | 22 | 2 | 6,515 |
| 31 | 195,450 | 16 | **0** | **0** |

Up to rotation and repetition only four simple words arise. Two are
constant. The other two have bounded length even as residue paths.

| Repeated word | Prime checked | Longest possible consecutive digits avoiding that prime |
|---|---:|---:|
| 111122112222 | 31 | 63 |
| 11112222222222 | 19 | 48 |

These last checks start at each phase of the word and every nonzero
residue. They stop upon first reaching zero. The word has one digit
per odd step.

For the precise totals contract each component to a vertex. On the
resulting directed acyclic graph use the maximum, over paths, of
the sum of the vertex weights and the weights of connecting edges.
Compute four maxima separately. The weights in order count connecting
edges, constant pieces, other digits, and runs.

| Contribution | Four weights |
|---|---|
| Connecting edge | $(1,0,1,1)$ |
| Singleton with no loop | $(0,0,0,0)$ |
| Constant simple word | $(0,1,0,1)$ |
| Other simple word of maximum length $b$ | $(0,0,b,b)$ |
| Branching component | The four bounds from its next lift |

Concatenating two pieces cannot produce more runs than the sum
of their separate counts. The result is $(1255,9,1349,1353)$.
The checker verifies the ordering of every edge between components
and replays the simple words. The 1,255 connecting edges are
already included in the 1,349 other digits.

### From an arbitrary length bound to a recurrence theorem

A path avoiding both alternatives in (1) forever would therefore
eventually have a constant digit. Neither constant is possible for
an infinite positive integer orbit avoiding 1. A run of length $b$
from $x$ to $y$ has

$$
2^b(y+1)=3^b(x+1)\quad(e=1),\qquad
4^b(y-1)=3^b(x-1)\quad(e=2).
$$

In both cases $3^b$ divides a positive integer at most $y+1$ when
$x,y>1$. Equivalently, divisibility of $x+1$ by $2^b$, or $x-1$
by $4^b$, also bounds the length from a fixed start. This proves
(1) infinitely often.

For a quantitative version, on a path or cycle in $[m,M]$ with $m>1$
put

$$
B=\min\left\{\lfloor\log_3(M+1)\rfloor,\
\left\lfloor\log_{4/3}\frac{M-1}{m-1}\right\rfloor\right\}.
$$

Each constant piece has length at most $B$ by the displayed identities.
For $e=1$ use $(y+1)/(x+1)\le(M-1)/(m-1)$ and $3/2>4/3$.
Thus an event-free string of states has length at most
$1350+9B$, since its internal edges all qualify for the decomposition.

If a nontrivial cycle has $s$ odd states, and $h$ counts the union
in (1) once per slot, the $h$ event-free gaps yield

$$
\boxed{h\ge\left\lceil\frac{s}{1351+9B}\right\rceil.} \tag{4}
$$

This also shows that sparse events force large excursions. If $d$
steps use at least three halvings, at least $h-d$ states are divisible
by one of these primes. Some one prime therefore appears at least
$\lceil(h-d)/8\rceil$ times. No part of this forces the simultaneous
presence of 11 and 31.

For a nonrepeating infinite path, let $h(n)$ count the events among
the first $n$ odd states. Even without bounding its height we have
$h(n)=\Omega(\log n)$ for fixed initial value. Indeed an event-free
string beginning at index $j$ has initial $\log_2(x_j+1)\le
j+\log_2(x_0+1)$. Each of the other 1,349 possible digits increases
this log by at most one. A constant piece has length at most its
initial log by binary divisibility, so the log plus elapsed-length
estimate at most doubles across each such piece. More precisely
start with $A=j+\log_2(x_0+1)$, add one per individual digit,
and replace $A$ by $2A$ per constant piece. This majorizes the
initial bound plus elapsed steps. The next event thus occurs by
index $2^9(j+\log_2(x_0+1)+1349)+1$. Iteration proves the claim.

## 4. Why a fixed set of primes alone cannot finish the proof

Take any finite set of odd primes, with odd product $m>1$, and
let $h$ be the multiplicative order of 2 modulo $m$.
The same argument works with odd prime powers in the product.
Both digits $1$ and $1+h$ fix residue $-1$ modulo $m$, since
$3(-1)+1=-2$. This is why the binary alternative in (1) matters.

**Finite integer paths.** Put $\alpha=\log_2 3$ and choose
cumulative exponents

$$
E_j=j+h\left\lfloor\frac{(\alpha-1)j}{h}\right\rfloor.
$$

Their differences are 1 or $1+h$. For every $j>0$ we have
$0<j\alpha-E_j<h$. As in §1, prescribe an arbitrary finite prefix
using a binary congruence together with $X\equiv-1\bmod m$.
For each fixed length the starting value can be made large enough
that every subsequent state is strictly between $X$ and $2^h X$.
Every state avoids every selected prime and the average halving
count tends to $\alpha$ as the lengths grow.

**Positive rational cycles.** Even imposing exact closure over
the rationals, large minimum and an average just above $\alpha$
does not remove this obstruction. For each large integer $j$ choose
$s>j^2$, $s\equiv1\bmod\varphi(m)$ and an integer $t$ such that

$$
N=s+ht,\qquad \frac1{2j}<\eta=N-s\alpha<\frac1j.
$$

This is possible because the fractional parts of $s(\alpha-1)/h$
are dense on the indicated arithmetic progression, by irrationality.
Take $t$ to be the next integer above $s(\alpha-1)/h$.
Then $0<t<s$. Form the cumulative sums
$E_i=i+h\lfloor it/s\rfloor$. The digits are again 1 and $1+h$.
Produce a second word by interchanging one adjacent pair of unequal
digits. Both have the same $s,N$. For either word
$-2h\le E_i-iN/s\le h$, since the interchange changes one prefix
by exactly $h$.

With $D=2^N-3^s>0$ the rational starting value is $C/D$, with
$C$ as in §1. Each rotation has the same denominator before reduction
and a positive odd numerator. These are exact odd steps over the
rationals. For each prime $p\mid m$ other than 3, $D\equiv 2-3=-1$
modulo $p$ by the chosen congruences and Euler's theorem. At 3,
$D$ is a unit automatically. Thus the fixed point is unique modulo
$m$ and must be $-1$ at every rotation. All numerators and reduced
denominators avoid every chosen prime.

The two constants $C,C'$ differ in just one term. Up to sign their
difference is $3^a2^b(2^h-1)$ for nonnegative $a,b$.
As $D$ is coprime to 6, the reduced denominator of $(C-C')/D$
is at least $D/(2^h-1)$. It divides the product of the two reduced
denominators. Choose the word whose reduced denominator is larger.
That denominator is at least $\sqrt{D/(2^h-1)}$ and grows exponentially
in $s$, since $D=3^s(2^\eta-1)>3^s\log(2)/(2j)$.

Finally $\prod_i(1+1/(3x_i))=2^\eta$ on either cycle. Its minimum
is at least $1/[3(2^\eta-1)]$ and tends to infinity. Its maximum
divided by its minimum is at most $2^{3h+2\eta}$, by the prefix
discrepancy bound and the same product applied to any subarc.
These examples fail integer closure while passing all the specified
finite divisibility tests.

## The unresolved implication

The [upper bound](Mixed-341.md) limits weighted visits to 341 and
$341^2$. For a contradiction we need a lower bound on that same
score exceeding its allowed value, or another incompatible condition.
An isolated forced visit, or a visit to just one prime, is insufficient.
The evidence here narrows the alternatives and excludes indefinite
avoidance in specific regimes. None of the constructions gives a
nontrivial positive integer cycle or a divergent positive integer orbit.
