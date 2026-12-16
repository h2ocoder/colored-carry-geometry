# Depth ten by bounding just the starts we count

[Cycle theorem](Cycle-drop-bridge.md) · [Depth eight](Cycle-depth-eight.md) · [Depth nine](Cycle-depth-nine.md) · [Arithmetic certificate](../experiments/cycle_depth_ten.py)

**Theorem.** On a positive integer cycle of the shortened
Collatz map with minimum $m\ge2^{71}$, suppose depth ten
occurs and every lower depth is uniform. Choose a shortest
depth-ten block. It gives a true first drop at its endpoint.
The same holds for all starts at least $2^{120}$ sharing
its decision word. Its length is less than $2^{242}$.

Thus the [power split](Cycle-drop-bridge.md) holds when
$D=v_2(m+1)\le10$, with $t<2^{242}$. If $D=10$ and lower
depths are uniform, choose $x=m$ and $y$ starting a shortest
depth-ten block of length $t$. Its true drop prevents $x$
from having this same first-negative time. The power
congruence argument gives an odd $3\le u<2^{t-10}$ with
$x^u\equiv y\bmod 2^t$ and $x\not\equiv y\bmod 2^t$.
Every positive lift of $u$ modulo $2^{t-10}$ gives a power
at least $2^{213}$ sharing the word, hence the same drop
time. Avoidance requires $m\equiv-1\bmod2048$.

## A bound for the starts of high-depth blocks

Keep the notation and counting recurrence of
[depth eight](Cycle-depth-eight.md) and the partial-block
argument of [depth nine](Cycle-depth-nine.md). For clarity,
$\alpha=\log_2 3$, $\beta=\alpha-1$, $n(k)=\lfloor k\alpha\rfloor+1$,
$r(K)=\min_{1\le i\le K}n(i)/i$ and
$B(K)=1+K+\lfloor\beta/(r(K)-\alpha)\rfloor$.

Suppose first that the word is read from any start
$y\ge2^{71}$ with distinct inputs before the endpoint.
The original cycle start qualifies. Let $b,b',L,a$ be
the row with $2^b\le y<2^{b'}$.

| $b$ | $b'$ | $L$ | $a$ | $K$ |
|---:|---:|---:|---:|---:|
| 71 | 76 | 50 | 8 | 66411904500 |
| 76 | 87 | 57 | 8 | 809550545727 |
| 87 | 107 | 70 | 7 | 7096870569920 |
| 107 | 139 | 90 | 7 | 7951759274517520 |
| 139 | 155 | 100 | 7 | 838219296672592660 |
| 155 | 313 | 200 | 6 | 934366033502841977897895 |
| 313 | 482 | 320 | 6 | 936737251530171159632954323195251574396479 |

Here $H_h$ is the maximum number of crossing prefixes for a
fixed lower profile at depth $h$ with threshold $L$. The
certificate evaluates the same recurrence as before and sets

$$
 K=\max\left\{B^{\circ(10-a)}(L-1),\
       \max_{5\le h\le a}B(L-1)(11-h)(H_h+1)\right\}.
$$

If $k_a<L$, the first term already bounds $k_{10}$.
Otherwise take $h$ least with $k_h\ge L$. Since $k_4\le41$,
we have $5\le h\le a$. Suppose for contradiction that we can
read through the $(K+1)$st odd input, and take the prefix
ending with that decision.

Every node of depth $j\ge h$ begun in this prefix has at
most $10-j\le5$ ancestors. Each child begins at a margin
at most $\beta$ above the start of its parent. Hence the
margin at **the start of such a node** is at most $5\beta$.
Every earlier input is at least $y$ and at most $K$ earlier
inputs are odd. Thus the node's starting value is at most

$$
 y(3/2)^5\exp(K/(3y))\le y(3/2)^5(1000/999)<8y.
$$

This smaller interval suffices because only those starts
are used for distinguishing prefixes. All rows satisfy
$2^{\lfloor\alpha L\rfloor}\ge8\cdot2^{b'}>8y$.
At each depth from $h$ to ten there are at most $H_h$
completed nodes, via their respective compulsory depth-$h$
descendants, and at most one unfinished node. The same
charge for the opening odd and all direct low-depth child
subtrees is at most $B(L-1)$ per begun node. Thus the
prefix has at most $K$ odd inputs, a contradiction.

For $y\ge2^{482}$ use $K=B(U)$ with $U$ the depth-nine
universal odd-count bound. The checker verifies
$n(B(U))<2^{242}$ and $r(K)>\alpha+2^{-b-1}$ for each
row including $b=482$, using 320 logarithm terms and
interval width $10^{-170}$. As in the previous proof, the
additive correction is at most $k_{10}/(3y\ln2)$ in base-two
logarithms. The negative margin therefore gives a true drop.

## Distinctness for copied words

If a start $z\ge2^{120}$ sharing this word had a repeated
input before the endpoint, its orbit would enter a closed
cycle strictly above $z$. Its least value occurs at an
interior node of the given block, so its own first-negative
word is a complete lower-depth block in the decomposition.
At depth at most eight the universal arithmetic test forces
a drop. At depth nine the original node's depth was uniform,
so it was a shortest block there. The depth-nine theorem
for copied words forces the same conclusion. Both violate
minimality in the closed cycle. This gives distinctness and
finishes the proof. The argument does not exclude cycles
whose minimum has greater depth.
