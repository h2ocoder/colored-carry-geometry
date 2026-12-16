# A repeated parity prefix rules out the eighth obstruction

[Cycle argument and notation](Cycle-drop-bridge.md) · [Integer certificate](../experiments/cycle_depth_eight.py)

Use the shortened Collatz map, with one division by two at
each step. Let $m\ge 2^{71}$ be the minimum of a hypothetical
positive integer cycle. The depth of a start is $d(x)=v_2(x+1)$.
It counts the length of its initial run of odd inputs.
Write $\alpha=\log_2 3$, $\beta=\alpha-1$. The margin of a
word with $k$ odd inputs in $t$ steps is $k\alpha-t$.
At each start, stop on the first strictly negative margin.
Call this a block. Its length is $n(k)=\lfloor k\alpha\rfloor+1$
and its deficit is $\delta(k)=n(k)-k\alpha$.

**Theorem.** Suppose depth eight occurs and, for each depth
below eight, all its starts have the same block length. Choose
any shortest depth-eight block on the cycle. At its end the
orbit is strictly below its starting value $y$ for the first
time. The following bounds on the block apply.

| Range of $y$ | At most this many odd inputs | At most this many steps |
|---|---:|---:|
| $[2^{71},2^{90})$ | 37,400,008,500 | 59,277,611,000 |
| $[2^{90},2^{120})$ | 14,040,270,950,400 | 22,253,302,956,349 |
| $[2^{120},\infty)$ | 1,523,023,625,342,009,070 | 2,413,935,333,879,471,953 |

**Consequence.** The power congruence theorem in
[§1 of the cycle argument](Cycle-drop-bridge.md) extends to
$D=d(m)\le8$, with the last time bound above. If $D=8$
and all earlier depths are uniform, the minimum cannot have
a shortest depth-eight block because it cannot fall. Pair the
minimum $x=m$ with the start $y$ of a shortest block of length
$t$. As in that theorem, their different parity words give
an odd exponent $3\le u<2^{t-8}$ with $x^u\equiv y\bmod 2^t$.
Every positive lift of this exponent gives a start at least
$2^{213}$, so the last row's arithmetic drop test below
applies to this word even if $x^u<y$. Thus avoidance of the
power split forces $m\equiv-1\bmod512$.

## How a long block would force a repeated state

The complete period has negative margin, so our block has
length at most the least period. Its input states are distinct.
By [the shortest-block decomposition](Cycle-drop-bridge.md),
each positive-depth block in the following recursive parsing
consists of its opening odd decision followed by complete
blocks of lower depths, called its children. The first child's
depth is one less than its parent's. Indeed no interior start
can have depth at least the parent's, as this would give a
strictly shorter block at the same depth. Every lower depth
is uniform, so the same argument applies recursively.

Let $k_j$ be the fixed odd count at depth $j<8$, and $k_8$
the odd count in the chosen block. These counts strictly
increase because of the compulsory child. The sum of the
deficits of the children except the last is less than $\beta$.
For an integer $K\ge1$ put

$$
 r(K)=\min_{1\le i\le K}\frac{n(i)}{i},\qquad
 B(K)=1+K+\left\lfloor\frac{\beta}{r(K)-\alpha}\right\rfloor .
$$

If all children have counts at most $K$, then the parent
has count at most $B(K)$. The opening odd costs one input,
the final child costs at most $K$ odd inputs, and all
nonfinal children together have fewer than
$\beta/(r(K)-\alpha)$ odd inputs. This last estimate holds
also for **any subset** of the nonfinal children with counts
at most $K$, regardless of the sizes of their siblings.

The depth-seven result gives $k_7\le3\,523\,136\,465$.
Applying $B$ gives the last row's bound $U$ on $k_8$ for
every $y$. The maximum margin of a depth-$j$ block is at
most $j\beta$ by induction. Each child begins with margin
at most $\beta$ above its parent's starting margin, and
an even block has maximum margin zero. All inputs before
the block ends are at least $y$ since each nonempty proper
prefix has positive margin. For every such input $z$,

$$
 y\le z\le y(3/2)^8\exp(U/(3y))<27y.
$$

In fact the multiplicative correction to the ideal slope
at an odd input $w$ is $1+1/(3w)$. Here $U/(3y)<1/1000$
and $\exp(1/1000)\le1000/999$.

Choose $L=60$ in the first row and $L=80$ in the second.
In both cases $2^{\lfloor\alpha L\rfloor}>27y$. If $k_6<80$
we already have $k_7\le B(79)=1530$ and
$k_8\le B(1530)=403853$. Otherwise let $h$ be the first
depth with $k_h\ge L$. Since $k_4\le41$, we have $h=5$ or $6$.

In the parse tree, consider the nodes of depths $h$ through
eight. At each depth-$h$ node keep the prefix ending at the
first child boundary with at least $L$ cumulative odd inputs,
including the opening odd. Its margin is less than one, so
its length is at least $\lfloor\alpha L\rfloor$. Two equal
prefixes of that length or longer would require the same
starting value modulo $2^{\lfloor\alpha L\rfloor}$, since
each shared parity removes one factor of two from a difference.
Both inputs are below $27y$, so they would be identical.
This contradicts distinctness in a single period.

Consequently the number of depth-$h$ nodes is bounded by the
number $H_h$ of possible prefixes for this fixed lower profile.
At any one higher depth the number of nodes is also at most
$H_h$. Following compulsory first children down to depth $h$
is injective on the nodes of any fixed depth because those
subtrees are disjoint.

Finally charge each such node of depth at least $h$ for its
opening odd and **all** inputs of odd parity in its direct
children of depth below $h$. These charges partition the odd
inputs. A lower child costs at most $L-1\le79$ odd inputs.
By the subset estimate above each node's charge is at most
$B(79)=1530$, even if it has very large other children. Hence

$$
 \boxed{k_8\le1530(9-h)H_h.}
$$

## Counting prefixes with a fixed profile

Uniformity fixes only the counts, so we allow multiple words
per depth. For each depth $j<h$ store a pair $(k_j,A_j)$,
where $A_j$ bounds the number of complete words at that
depth for this fixed profile. Begin with $(0,1),(1,1)$.
To extend a profile by one depth, start with one odd decision
and the compulsory child, with multiplicity equal to its
$A_j$. At each child boundary let $i,t$ be the cumulative
odd count and length.

1. If $i\ge L$, add the multiplicity to the crossing-prefix
   total and stop this branch.
2. Otherwise if $t=n(i)$, add it to the total for complete
   words with count $i$ and stop this branch.
3. Otherwise $t=n(i)-1$, since the margin is in $(0,1)$.
   Append any available child $j$ with increments
   $(k_j,n(k_j))$, multiplying the multiplicity by $A_j$.

Continuing branches can be combined at a given $i$ by
addition. The zero-count child ends the branch, so all
continuing transitions strictly increase $i$. For every
positive complete-word total below $L$, extend the profile
with that count and its total. This covers every possible
lower profile by induction. At a given depth take the
**maximum** of the crossing totals over profiles, since a
single cycle fixes all lower counts. Replacing possible
child words by independent choices can only enlarge the totals.

| $L$ | Bound on $H_5$ | Bound on $H_6$ |
|---:|---:|---:|
| 60 | 25,992 | 8,148,150 |
| 80 | 503,064 | 3,058,882,560 |

These counts give the first two rows of the theorem.

## Converting a negative margin into a drop

Let $K$ be a row's bound on $k_8$ and $2^b$ its lower
endpoint. In each case the certificate checks

$$
 r(K)>\alpha+2^{-b-1}.
$$

It constructs adjacent fractions bracketing $\alpha$ with
denominator sum greater than $K$ and upper denominator
at most $K$. Their determinant has magnitude one, so the
upper fraction equals $r(K)$. The same procedure verifies
the values of $B$ used above. The rational enclosure of
$\alpha$ comes from [the earlier certificate](../experiments/cycle_drop_bridge.py).

For any start $y\ge 2^b$ with this first-negative word,

$$
 \log_2(T^{n(k_8)}(y)/y)
 \le -\delta(k_8)+\frac{k_8}{3y\ln 2}<0,
$$

using $\ln 2>2/3$. Every earlier nonempty prefix increased
the start. This proves the claimed first drop. The argument
does not rule out the cycle itself.
