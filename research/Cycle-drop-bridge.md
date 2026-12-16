# A first-drop mismatch between two states of one cycle

[Excursion or four distinct states](Cycle-height-exclusion.md) · [Drift budget](Cycle-visit-count.md) · [Integer certificate](../experiments/cycle_drop_bridge.py)

Use the shortened step $T(x)=x/2$ for even $x$, $(3x+1)/2$
for odd $x$. Let $m$ be the minimum in a positive integer cycle
of least period $N$, let $s$ count its odd inputs and let $M$
be its largest **odd** input. Write $Y=(3M+1)/2$ for its largest
state of either parity. Assume $m\ge 2^{71}$. This is an explicit
hypothesis. To apply it to all nontrivial cycles one can use
[Barina's published verification](https://doi.org/10.1007/s11227-025-07337-0).

For a start $x$ put $d(x)=v_2(x+1)$, the number of consecutive
odd decisions at its beginning. Indeed each odd decision multiplies
$x+1$ by $3/2$ in the sense that $T(x)+1=3(x+1)/2$.
Let $\tau(x)$ be the first time strictly below $x$, with value
infinity if there is none. Write $D=d(m)$. The prime-power
question becomes a question about these classes of actual states.

## 1. A forced split, with no upper bound on the period

The [depth-ten extension](Cycle-depth-ten.md) gives the following
conclusion. Either the cycle contains the power relation below,
or its minimum has **at least eleven trailing binary ones**.
In the latter case the first eleven odd inputs force
$$
 m\equiv -1\pmod{2048},\qquad
 \frac{M+1}{m+1}\ge(3/2)^{10}>57 .
$$
Indeed the first ten steps already give the displayed ratio at
an odd state. This restriction has no upper cutoff on $s$.
The separate [height theorem](Cycle-height-exclusion.md)
forces frequent visits above $7m/2$ for $s\le2^{16384}$, and
a relation among four distinct states if excursions above
$4m$ are sufficiently infrequent.

**Theorem.** If $D\le10$, there are two distinct odd states
$x,y$ on this one cycle with the same depth $2\le d\le D$,
a positive odd exponent $u$ and a time $t$ such that

$$
\begin{gathered}
 t<2^{242},\qquad 3\le u<2^{t-d},\\
 x^u\equiv y\pmod{2^t},\qquad x\not\equiv y\pmod{2^t},\\
 \tau(x)>t,\qquad \tau(y)=\tau(x^u)=t .
\end{gathered}
$$

In fact the first drop of $x^u$ occurs at $t$ for **every**
positive exponent in that class modulo $2^{t-d}$.
Only $x$ and $y$ must be on the cycle. The equality of parity
words does not imply that $x^u$ itself is on it.

Here are the bounds from the proof when the first depth with
a split is known. The time includes the final division by two.

| First split depth | Upper bound on odd decisions in the shorter block | Time bound |
|---:|---:|---:|
| 2 | 3 | 5 |
| 3 | 10 | 16 |
| 4 | 41 | 65 |
| 5 | 1,477 | 2,341 |
| 6 | 259,232 | 410,873 |
| 7 | 3,523,136,465 | 5,584,039,182 |

For larger depths see the separate proofs at
[depth eight](Cycle-depth-eight.md),
[depth nine](Cycle-depth-nine.md) and
[depth ten](Cycle-depth-ten.md). They count how many repeated
binary prefixes can fit below a given height. The argument
below proves the first seven depths and the reduction used
in all three extensions. To verify the chain of bounds, run
the following commands from the repository root.

```bash
set -e
python3 experiments/cycle_drop_bridge.py
python3 experiments/cycle_depth_eight.py
python3 experiments/cycle_depth_nine.py
python3 experiments/cycle_depth_ten.py
```

**Example at depth two.** A state $x=11\bmod16$ survives four
steps. Its cube has the decisions of any $y=3\bmod16$, which
drops at four. If the first split instead occurs at time five,
$x=27\bmod32$ survives five and $y=11\bmod32$ falls at five.
Here $27^3=3\bmod32$ and $27^5=11\bmod32$. The second
possibility occurs in this argument only when the first split
was unavailable, as we choose the shortest crossing at the
first split depth.

For an explicit population of **four distinct states**
in a restricted height and period range, the
[product transfer theorem](Cycle-product-transfer.md) gives
a stronger match $uvw\equiv z\bmod192$. Its three factors
survive four steps while the fourth state first drops at four.
The [sign rule](Cycle-odd-range.md) gives the opposite relation
modulo three after advancing each by two odd steps.

## 2. The first downward slope

Let $\alpha=\log_2 3$, $\beta=\alpha-1$, and
$S_i$ count odd decisions in the first $i$ steps of a start.
Define the margin $H_i=\alpha S_i-i$ and the first negative
time $\sigma=\min\{i\ge1:H_i<0\}$. A complete turn has negative
margin, by multiplying the step ratios around the cycle. Thus
$\sigma\le N$ at every rotation, including the minimum.
All nonempty proper prefixes of this block have positive margin,
since $\alpha$ is irrational. They stay strictly above the start.

The last decision is even. With $k$ odd inputs, the length
and deficit of this block are therefore
$$
 n(k)=\lfloor k\alpha\rfloor+1,\qquad
 \delta(k)=n(k)-k\alpha.
$$
This also treats an even start with $k=0,n=1,\delta=1$.
Call a depth uniform if all its starts have the same $\sigma$,
equivalently the same $k$. Depth zero and depth one are
uniform, with words 0 and 10 respectively. Within any cycle
with depth $D$ all depths from zero through $D$ occur.

**Shortest block at a depth.** Fix $d\ge2$ and choose a shortest
block beginning at depth $d$. No other input in this block has
depth $\ge d$. In fact at each interior time $i$ the margin
is positive, so the suffix from $i$ has negative margin at the
end of the original block. Its own first negative time is
strictly shorter. A second depth-$d$ start contradicts minimality.
Any larger depth would pass through depth $d$ on the way to the
last even decision, with the same contradiction.

Remove the initial odd decision. Parse the rest from left to
right into successive first-negative blocks, called children.
Each child ends no later than the original endpoint by the
suffix argument, so this is an exact decomposition. The first
child has depth $d-1$. Every child has depth at most $d-1$.
If the lower depths are uniform, their fixed counts
$k_0,\dots,k_{d-1}$ are the only possible child counts.
The first odd step earns margin $\beta$. The sum of the child
deficits is strictly less than $\beta$ until the final child,
which takes it strictly above $\beta$. This uses the whole
cycle only to ensure a crossing exists. It applies even when
other blocks at depth $d$ are longer.

## 3. A finite bound from the child counts

Start with the count list $(0,1)$. Extend the list one depth
at a time by the rule just proved. The following recurrence
keeps an upper set of possible lists. For a given list, start
at $(i,t)=(1+k_{d-1},1+n(k_{d-1}))$. Here $i,t$ are the
cumulative number of ones and total decisions, after the
compulsory first child.

* If $t=n(i)$, record $i$ as a possible next count and stop
  this path.
* Otherwise $t=n(i)-1$. Add $(k_j,n(k_j))$ for each $0\le j<d$
  and repeat. It suffices to visit each continuing $i$ once.

Indeed a continuing margin lies strictly between zero and
one, and the final margin lies strictly between minus one and
zero. Hence the claimed two possibilities. The number of
children is finite since the possible deficits form a finite
set of positive numbers. The [checker](../experiments/cycle_drop_bridge.py)
counts the following lists, using integer arithmetic.

| Last depth | Lists | Maximum $k$ | Smallest $n(k)/k$ at any positive depth so far |
|---:|---:|---:|---:|
| 2 | 2 | 3 | $5/3$ |
| 3 | 6 | 10 | $8/5$ |
| 4 | 59 | 41 | $65/41$ |
| 5 | 2,131 | 1,477 | $2024/1277$ |
| 6 | 798,341 | 259,232 | $200978/126803$ |

At depth seven every child except the last together accounts for
at most
$$
 \left\lfloor\frac{\beta}{200978/126803-\alpha}\right\rfloor
 =3\,522\,877\,232
$$
odd decisions. Add the first one and at most 259,232 in the last
child. This proves the count bound through depth seven in §1. For all arithmetic
comparisons the checker brackets $\alpha$ by consecutive multiples
of $10^{-45}$, using 90 terms of
$\ln x=2\sum_{j\ge0}z^{2j+1}/(2j+1)$ with $z=(x-1)/(x+1)$ and
a geometric bound on the remainder. Each needed floor is certified
on the entire interval.

## 4. Why these slopes give true drops

For every integer $1\le k\le 2^{36}$,
$$
 \frac{n(k)}k\ge\frac{10439860591}{6586818670}
 >\alpha+2^{-72}.
$$
The checker verifies the adjacent fractions
$$
 \frac{103768467013}{65470613321}
 <\alpha<
 \frac{10439860591}{6586818670}.
$$
Their cross determinant has magnitude one and their denominator
sum exceeds $2^{36}$. A fraction strictly between them has
denominator at least that sum, by adding the two positive
cross differences with the corresponding denominator weights.

At any start $y\ge2^{71}$ all the inputs before its first
negative margin are at least $y$. Hence at that time
$$
 \log_2(T^{n(k)}(y)/y)
 \le -\delta(k)+\frac{k}{3y\ln 2}<0
$$
in this count range, since $\ln2>2/3$.
This argument needs only a large start and its parity word.
In particular $D\ge2$ because depth one always falls at time two.

If all depths through $D\le7$ were uniform, the preceding
bound would force a true drop at the minimum. Take instead
the first nonuniform depth $d\le D$. Choose $y$ with minimum
$\sigma=t$ at this depth and $x$ with a longer $\sigma$.
The bound applies to the shortest block by uniformity of all
lower depths. Thus $\tau(y)=t$ and $\tau(x)>t$.

For $d\ge2$ all odd powers of $x$ still have depth $d$.
For even $a>0$,
$v_2(x^a-1)=d+v_2(a)$, first by factoring $x^2-1$ and then
by successive squaring and removal of the odd part of $a$.
Consequently the odd powers with $1\le u<2^{t-d}$ run once
through all residues of depth $d$ modulo $2^t$. Here $t\ge d+1$
since the block ends with an even decision. Equal low $t$ bits
give exactly the same first $t$ parities, as each shared
decision removes one factor of two from a difference.
Thus the unique exponent giving $y$ cannot be one. The
large-start argument applies to every positive lift, proving
the theorem through depth seven. The three extensions listed
in §1 give the corresponding shortest-block and lifted-word
tests at depths eight through ten.

## 5. A restriction at arbitrary depth using actual values

Suppose there is **no pair** of odd states at the same depth
with different actual first-drop times, including infinity.
This assumption is stronger than absence of the short witness
in §1. Then **the first peak after the minimum must already
be the global peak**, and
$$
 \boxed{Y+1=(3/2)^D(m+1),\qquad M+1=(3/2)^{D-1}(m+1).}
$$

Indeed only the minimum has infinite first-drop time, so its
depth occurs once. A longer run would pass through this depth
again. Every actual drop time at positive depth strictly exceeds
the time at the next lower depth. To see this, an odd step
raises its input, and when the original start first drops,
its successor must already have dropped below that successor's
own start. The same comparison holds with infinite time at $m$.

Take the segment from $m$ to $Y$ and list its suffix minima
in chronological order, including both endpoints. They strictly
increase. Every one short of the endpoint is odd. For two
successive listed positions $i<j$ the earlier one's first drop
is beyond the endpoint or infinite. At that drop the start at
$j$ must also be below its own value. Thus first-drop times
strictly decrease along the list, so the depths strictly decrease.
There are at most $D$ increases. Each next listed value is at
most the immediate successor of the previous one, so each
increase multiplies the value plus one by at most $3/2$.
But the initial run of $D$ odd decisions already attains this
upper bound. The claimed equalities follow.

This proves a separate test even outside the finite depth range.
If the highest peak occurs elsewhere, actual first-drop times
split within a depth. At an arbitrarily late split two starts
can in principle share the same binary decisions, with the
additive correction deciding the drop. The proof of a genuinely
different binary word in §4 used a quantitative separation.

## 6. What the forced incompatibility establishes

A power of a surviving state can be forced into the binary
class of a real dropping state on that very cycle. This
does not make a contradiction at the minimum. If the dropping
word has $t$ steps, $k$ odd inputs and affine numerator $C$,
the cycle requires
$$
 2^t m\le 3^k y+C < 2^t y.
$$
The remaining issue is to force a match with
$y<(2^t m-C)/3^k$. For the four-step drop this is
$y<(16m-5)/9$. A purely binary match does not supply that
upper bound.

Other results on the same question include
[balanced product congruences](Cycle-single-residue.md),
[restrictions on exact equalities](Cycle-window-products.md),
[frequency of long delays](Cycle-odd-range.md) and a
[uniform bound on the sum of all cycle drifts](Cycle-visit-count.md).
