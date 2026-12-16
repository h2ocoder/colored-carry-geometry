# Depth nine by counting before a possible escape

[Original cycle theorem](Cycle-drop-bridge.md) · [Depth eight](Cycle-depth-eight.md) · [Arithmetic certificate](../experiments/cycle_depth_nine.py)

The shortened Collatz map uses one division by two per step.
Let the minimum $m$ of a positive integer cycle be at least
$2^{71}$. At a start $x$ write $d(x)=v_2(x+1)$ for its initial
run of odd inputs. A block ends at the first negative margin,
where the margin of $t$ decisions with $k$ odd inputs is
$k\alpha-t$ and $\alpha=\log_2 3$. A depth is uniform if
all its starts on this cycle have the same block length.

**Theorem.** Suppose depth nine occurs and all depths below
nine are uniform. Choose a shortest depth-nine block on the
cycle. Its first negative margin is a true first drop.
The same is true for every integer start at least $2^{120}$
sharing this entire block of decisions.

**Consequently the power split in
[the original theorem](Cycle-drop-bridge.md) holds for
$D=d(m)\le9$**, with the following universal time bound
for a first split at depth nine.

$$
 t\le 1\,684\,334\,082\,817\,945\,372\,512\,368\,594\,830\,915\,246.
$$

If $D=9$ and the earlier depths are uniform, the minimum cannot
have a shortest block there. Set $x=m$ and let $y$ start a
shortest block of length $t$. The odd-power argument gives
$3\le u<2^{t-9}$ with $x^u\equiv y\bmod 2^t$ and
$x\not\equiv y\bmod 2^t$. Every positive lift of $u$ modulo
$2^{t-9}$ gives a power at least $2^{213}$. The theorem
therefore gives $\tau(x)>t=\tau(y)=\tau(x^u)$ for all these
lifts. Avoiding the split forces $m\equiv-1\bmod1024$.
This conclusion still permits a cycle.

## Counting in an initial segment

Use the [depth-eight notation and proof](Cycle-depth-eight.md).
In particular $k_j$ is the fixed odd count at depth $j<9$,
$k_9$ is the count of the chosen block, $\beta=\alpha-1$, and

$$
 n(k)=\lfloor k\alpha\rfloor+1,\qquad
 r(K)=\min_{1\le i\le K} n(i)/i,\qquad
 B(K)=1+K+\left\lfloor\frac{\beta}{r(K)-\alpha}\right\rfloor .
$$

The decomposition into lower-depth children depends only on
the decision word. The first child has depth one below its
parent, and every nonroot node has depth at most eight.
In particular $k_8\le1\,523\,023\,625\,342\,009\,070$
and $k_9\le B(k_8)$. The latter bound is much too large
to control the height by summing the additive corrections
at small starts. Instead we count the inputs **up to the
first possible escape from a fixed interval**.

For now let $y\ge2^{71}$ be any start sharing this word,
with all its inputs before the endpoint distinct. This
includes the original cycle start because a block has length
at most the least period. All those inputs are at least $y$,
by the positive margins at nonempty proper prefixes.

Fix one of the rows in the following table, with
$2^b\le y<2^{b'}$. The last column gives bounds $H_j$ on
the number of possible crossing prefixes for depths $j=5$
through $a$, evaluated with the same profile recurrence
as in the depth-eight proof. Each prefix stops at the first
child boundary with at least $L$ odd inputs.

| $b$ | $b'$ | $L$ | $a$ | $B(L-1)$ | $H_5,\ H_6,\ H_7$ as applicable |
|---:|---:|---:|---:|---:|---|
| 71 | 81 | 55 | 7 | 1505 | 19236, 2044704, 7547280 |
| 81 | 104 | 70 | 6 | 1520 | 117792, 81424500 |
| 104 | 152 | 100 | 6 | 4165 | 1757376, 280650407040 |
| 152 | 242 | 160 | 6 | 8339 | 876759552, 66352525998409728 |

Take any initial segment of decisions whose inputs are all
less than $41y$. If $k_a<L$, then the whole block has
at most $B^{\circ(9-a)}(L-1)$ odd inputs by repeated use of
the ordinary child bound. Otherwise let $h$ be the first
depth with $k_h\ge L$, so $5\le h\le a$.

At a fixed depth $j$ between $h$ and nine, the nodes are
disjoint. Each **completed** such node contains a distinct
depth-$h$ descendant obtained by following first children,
possibly the node itself. Their starting inputs are below
$41y$. Since $2^{\lfloor\alpha L\rfloor}>41\cdot 2^{b'}$,
equal crossing prefixes force equal inputs. Thus at most
$H_h$ such nodes are completed. At most one more node at
depth $j$ has begun and is unfinished.

As before, charge each begun node of depth at least $h$ for
its opening odd and all the odd inputs in its direct child
subtrees of depth below $h$. This covers every odd input
in the segment, and even the full charge of an unfinished
node is at most $B(L-1)$. Therefore the number of odd inputs
in the segment is at most

$$
 K=\max\left\{B^{\circ(9-a)}(L-1),\
       \max_{5\le h\le a} B(L-1)(10-h)(H_h+1)\right\}.
$$

In every row $K/(3\cdot 2^b)<1/1000$. Were some state to
reach $41y$, take the segment ending at the first such state,
so that all its **inputs** are still below $41y$. The margin
is at most $9\beta$ by induction in the decomposition.
The endpoint is at most

$$
 y(3/2)^9\exp(K/(3y))\le y(3/2)^9(1000/999)<41y.
$$

This contradiction lets us apply the same count to the
entire word.

## The drop test and the lifted powers

For starts at least $2^{242}$ we use just the universal
depth-nine bound, the last row below. The certificate verifies
$r(K)>\alpha+2^{-b-1}$ in each row.

| Lower exponent $b$ | Upper bound $K$ on $k_9$ |
|---:|---:|
| 71 | 34,075,973,715 |
| 81 | 1,197,630,167,577 |
| 104 | 4,675,635,781,303,060 |
| 152 | 2,213,254,857,202,954,920,524 |
| 242 | 1,062,696,487,804,333,056,033,247,418,015,585,720 |

Here $\alpha$ is bracketed between consecutive multiples of
$10^{-85}$ using 160 terms of the logarithm series. Adjacent
fractions bracketing $\alpha$ certify $r(K)$ as in the
depth-eight proof. Since $\ln2>2/3$, the endpoint satisfies

$$
 \log_2(T^{n(k_9)}(y)/y)
 \le k_9\left(\alpha-r(K)+1/(3y\ln 2)\right)<0 .
$$

Finally take an arbitrary start $z\ge2^{120}$ sharing the
word. Suppose two inputs before the endpoint coincide.
The initial input cannot recur because all proper nonempty
prefixes increase it. The repeated portion is a closed
cycle strictly above $z$. Its smallest value $w$ occurs
at an interior input of the word. Every interior input is
the root of one of the nonroot blocks in the parse tree,
including one-step blocks for even inputs. Hence the
first-negative block at $w$ is contained in the word and
has at most $k_8$ odd decisions. If even it drops immediately.
Otherwise the universal arithmetic test of
[depth eight](Cycle-depth-eight.md) forces a true drop
because $w\ge2^{120}$. Both contradict minimality in that
closed cycle. Thus the required distinctness holds for $z$,
which completes the proof.
