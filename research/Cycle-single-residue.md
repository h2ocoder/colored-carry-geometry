# Products of actual surviving starts on a single cycle

[Subproduct threshold](Subproduct-threshold.md) · [Rational cycles and rank](Cycle-local-rank.md) · [First drops](Exceptional-power-descent.md)

Use the shortened map $T(x)=x/2$ at even inputs and
$T(x)=(3x+1)/2$ at odd inputs. Count every division by two.
For a positive cycle of least period $N$, put
$m=\min x_i$, $M=\max x_i$, and $L=\lfloor\log_2 M\rfloor+1$.
A start $x_i$ **survives** $j$ steps if
$T^k(x_i)\ge x_i$ for $1\le k\le j$. Let $B_j$ count the
distinct residues modulo $2^j$ of such starts on the cycle.

**Theorem.** Every sufficiently large positive integer cycle has
some horizon
$$
\lfloor\tfrac12\log_2 L\rfloor\le j\le L
\qquad\text{with}\qquad B_j>7j/5 .
$$

In particular there are disjoint, nonempty, equally large sets
$I,J$ of positions on this **one cycle** such that

$$
\boxed{\prod_{i\in I} x_i\equiv\prod_{i\in J}x_i\pmod{2^j},
\qquad |I|=|J|\le 7j/25 .}
$$

All the individual factors survive $j$ steps, and their $j$-bit
residues are pairwise distinct, even across the two sets.
The products therefore have identical first $j$ decisions.
The conclusion does not say the products themselves occur on
the cycle, or that they survive $j$ steps. In particular a
balanced congruence of two products need not trigger a
first-drop incompatibility.

Sections 1 and 2 prove the theorem. Section 3 isolates an
obstruction to a proof using cyclic parity and size order alone.
There are nonintegral positive rational cycles with minimum tending
to infinity and **exactly one survivor residue at every horizon**.
Section 4 gives a shorter test for when that behavior must fail.

## 1. Large height spread forces many distinct labels

Suppose $m\le 2^{L/16}$ and let $j=\lfloor(L-1)/2\rfloor$.
Read the cycle from its minimum to its next maximum. List the
successive suffix minima of this segment in chronological order.
The first is $m$ and the last is $M$. If $u$ is a listed value,
the next one is the minimum strictly to its right and is
at most $T(u)$. All listed values before the maximum are odd.
We may assume $m\ge33$ for large cycles, since any finite
collection of integers meets at most finitely many cycles. Hence

$$
T(u)/u\le(3+1/33)/2=50/33<2^{3/5}.
$$

There are at least $(j-\log_2 m)/(3/5)$ listed values strictly
below $2^j$, by stopping at the first one at or above $2^j$.
These are distinct integers, so they are distinct even modulo
$2^j$. They survive to the maximum by definition. For another
$j$ steps after the maximum, all values are at least
$M/2^j\ge2^j$, since each step reduces its input by at most a
factor of two. Thus all the listed values below $2^j$ survive
$j$ steps, and

$$
B_j\ge (j-\log_2 m)/(3/5)> 7j/5
$$

for large $L$. The same estimate holds for any
$\log_2 m<j\le (\log_2 M)/2$. No theorem on linear forms is
needed in this case.

## 2. Restricted height spread forces many distinct labels

Suppose $m>2^{L/16}$. We show that for large $L$ some
$h=\lfloor\frac12\log_2 L\rfloor\le j\le L$ even has
$B_j>2^{10^{-14}j}$. The tiny exponent here only serves to give
an asymptotic contradiction.

### A finite encoding bound

Call a start $x$ good if $T^i(x)\ge x/2$ through $L$ steps.
Every start reaches a good start in at most $L^2$ steps. Indeed
while the current start is not good, jump to a value below half
of it within $L$ steps. There cannot be $L$ such jumps from
a positive integer below $2^L$. Since $T$ permutes this cycle,
$N$ is at most $L^2+1$ times the number of good starts.

At a good start $x\ge L$, write $s_i$ for the number of odd
inputs through $i$ decisions and $\alpha=\log_2 3$. For $i\le L$,

$$
\log_2(T^i(x)/x)=\alpha s_i-i+
\sum_{0\le k<i,\ T^k(x)\ \mathrm{odd}}
\log_2(1+1/(3T^k(x))).
$$

The sum is at most $2L/(3x\ln2)<1$. The left side is at least
$-1$, so the slope margin $\alpha s_i-i$ exceeds $-2$
at every prefix.

Parse the length-$L$ parity word from the left. End a block at
its own first strictly negative slope margin, then start a new
block. If no such crossing occurs in the remaining word, retain
it as one final block. Each completed crossing block has negative
margin. The sum of their deficits is less than two, by applying
the prefix bound just after the last crossing. A crossing block
of length $q$ with $s$ ones costs

$$
q-\alpha s\ge -\log_2(1-2^{-q})\ge2^{-q}
$$

because $2^q-3^s$ is a positive integer. Thus there are at most
$2^{h+1}$ completed blocks of length at most $h$, occupying at
most $h2^{h+1}$ bits. Blocks longer than $h$ number at most
$L/(h+1)$. Include the possible final block and put

$$
R=2^{h+1}+\lfloor L/(h+1)\rfloor+1.
$$

A crossing block of length $q>h$ ends in a zero, and its
length-$(q-1)$ prefix occurs at a cycle start surviving that
many steps. A positive margin forces survival because the affine
constant is nonnegative. A final noncrossing block of length
$q>h$ occurs at a start surviving all $q$ steps. Parity words
of length $j$ correspond bijectively to start residues modulo
$2^j$, since a matching decision removes one factor of two
from a difference. Hence the number of choices for such a long
block is at most $B_{q-1}$ or $B_q$, respectively.

Let
$$
b=\max_{h\le j\le L} (\log_2 B_j)/j .
$$
For fixed lengths and last-block type there are at most
$2^{h(2^{h+1}+1)}$ choices for the short blocks, including a
possible short final block. The long blocks give at most
$2^{bL}$ choices in total. All starts are below $2^L$, so
different starts have different length-$L$ words. Counting
compositions of $L$ and the two possible last-block types yields

$$
N\le (L^2+1)\left[
 L+2^{1+h(2^{h+1}+1)+bL}
 \sum_{u=1}^{\min(R,L)}\binom{L-1}{u-1}\right].
$$

Here $L$ accounts for possible small starts. As $R=O(L/\log L)$,
the binomial sum is $2^{o(L)}$, by
$\binom{n}{k}\le(en/k)^k$. We obtain

$$
\log_2 N\le bL+O(L\log\log L/\log L).
$$

The encoding argument works at unrestricted height spread too.

### Period versus minimum

Let $s$ be the number of odd inputs on the full cycle.
In natural logarithms,

$$
0<\Lambda=N\ln 2-s\ln 3
=\sum_{x_i\ \mathrm{odd}}\ln(1+1/(3x_i))\le N/(3m).
$$

Use the same real linear forms bound of Matveev as in
[the numerical size check](Subproduct-threshold.md#4-closing-the-numerical-size-gap-for-all-depths),
quoted in [Theorem 1 of *Linear forms in logarithms*](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf).
With two rational bases $2,3$, degree one, logarithmic height
bounds $1,2$ and coefficient bound $N$, it gives
$\ln\Lambda>-3\cdot10^{12}\ln(eN)$.
Hence $\log_2 m\le(3\cdot10^{12}+1)\log_2(eN)$.
Since $\log_2 m>L/16$ in this case, the encoding bound implies
$b>10^{-14}$ for all sufficiently large $L$. The maximizing
$j\ge h$ tends to infinity, proving the claim about $B_j$.

### From labels to products

In either case take $k=\lfloor7j/25\rfloor$ and choose $5k$
different surviving labels. There are
$\binom{5k}{k}\ge(5^5/4^4)^k/(5k+1)$ subsets of size $k$,
by using the maximum term of the binomial law with success
probability $1/5$. This exceeds $2^j$ for all large $j$ because
$5^{35}>2^{81}$. Two different subsets have equal products
modulo $2^j$. Cancel their common odd factors in the unit group.
This proves the displayed relation. In the restricted-spread
case $B_j>2^{10^{-14}j}$ even allows a fixed subset size
$10^{14}+1$ once $j$ is sufficiently large.

## 3. Exact rational cycles with one surviving label at every horizon

This section uses only elementary arithmetic. Put $\beta=1/\alpha$
and take successively larger $N$ at which $\{N\beta\}$ reaches
a strict positive record low. These exist with values tending to
zero by irrationality. Indeed pigeonholing fractional multiples
gives a positive multiple within $\epsilon$ of an integer on
either side. If its fractional part is $1-\delta$ with
$0<\delta<\epsilon$, multiply it by $\lfloor1/\delta\rfloor$
to obtain a positive fractional part below $\delta$.

Set $s=\lfloor N\beta\rfloor$. Take $N\ge8$. Then
$\gcd(s,N)=1$, since a common divisor would give a smaller
positive fractional part by division. We have
$D=2^N-3^s>0$ and $N-s\alpha\to0$.
For $0\le r<N$ define a parity word of length $N$ by prefix
counts
$$
S_j(r)=\left\lceil\frac{js-r}{N}\right\rceil,\quad
w_j(r)=S_{j+1}(r)-S_j(r),\quad 0\le j<N.
$$
All $S_0$ vanish and $S_N=s$. Passing to the next cyclic start
replaces $r$ by $r-s\bmod N$. For the positions
$t_0<\cdots<t_{s-1}$ of the ones in this word, counting from zero,
put
$$
C(r)=\sum_{a=0}^{s-1}3^{s-1-a}2^{t_a},\qquad X_r=C(r)/D.
$$
These are exact positive rational states. The same shortened
map works on rationals with odd denominator, with parity taken
modulo two. Direct rotation gives
$$
2C(r-s\bmod N)=3^{w_0(r)}C(r)+w_0(r)D.
$$
Here $C(r)\bmod2=w_0(r)$ and $D$ is odd. Thus the specified
decisions and the cyclic recurrence both hold.

**Order and denominator.** When $r$ increases by one, for
$0\le r<N-1$, only one prefix count decreases. Its index is
the unique $1\le j<N$ with $js\equiv r+1\pmod N$. The
change swaps the adjacent bits 10 to 01 at positions $j-1,j$.
This gives
$$
X_{r+1}-X_r=
\frac{2^{j-1}3^{s-\lceil js/N\rceil}}{D}>0.
$$
All states are therefore distinct, with least period $N$.
Each gap has reduced denominator exactly $D$ since $D$ is
coprime to six. All states have the same reduced denominator
by the recurrence, hence it too is $D$. For $N\ge3$, $D=1$
is impossible since $3^s$ is 1 or 3 modulo 8.
Even the smallest adjacent gap tends to infinity:
$2^{j-1}3^{-\lceil js/N\rceil}\ge1/6$ since $s/N<\beta$,
and $3^s/D=1/(2^{N-s\alpha}-1)\to\infty$. The minimum also
tends to infinity by the first term of $C(0)$.

**Survivor count and labels.** For $1\le q<N$, a start at
rank $r$ survives $q$ steps exactly when
$$
0\le r<\min_{1\le j\le q}(js\bmod N).
$$
This follows immediately from the strictly increasing rank order
and the rotation by $-s$. All these ranks have the same prefix
counts $S_j(r)=\lceil js/N\rceil$ through $q$. Moreover
$\lceil js/N\rceil=\lceil j\beta\rceil$, since
$0<j(\beta-s/N)<\{j\beta\}$ by the record property.
Thus every one of these prefixes has positive margin.
Consequently $B_q=1$ at every $q<N$. At $q\ge N$ only the
minimum survives, again giving one label. For $3\le q<N$
the shared residue is 3 modulo 8 since the first decisions
are 110. Its multiplicative order modulo $2^q$ is $2^{q-2}$,
by successive squaring. A signed product relation among these
labels requires its coefficient sum to vanish modulo $2^{q-2}$.
In particular, for $q\ge4$ no three such labels multiply to a
fourth.

**Predecessors.** Every odd rational start has a unique preceding
odd state in this cycle. Its exponent of division is 1 or 2,
as the gaps between successive ones in the word are 1 or 2
for $s/N>1/2$. Modulo 3 the odd states are units because
$D$ is coprime to 3 and each incoming odd step satisfies
$2^e x=3y+1$. Thus $x\equiv(-1)^e\pmod3$, just as for
integers. The minimum has incoming exponent 2, since a
one-halving predecessor would be smaller than the minimum.
In particular it is 1 modulo 3 and 3 modulo 4. These are
predecessors on the cycle. The existence of other smaller
predecessors off the cycle is a distinct question.

For example $N=65$, $s=41$ gives
$$
D=420491770248316829,\qquad
X_0=364625035073295549935/D.
$$
All 65 states lie between 867 and 2559 with gaps greater than 14.

| Horizon | Surviving starts | Their common residue modulo $2^q$ |
|---:|---:|---:|
| 3 | 17 | 3 |
| 4 | 17 | 11 |
| 5 | 10 | 27 |
| 8 | 3 | 251 |
| 16 | 3 | 23547 |
| 32 | 2 | 3384695803 |
| 64 | 1 | 12466316350106524667 |

The following check uses exact integers only.

```python
N, s = 65, 41
D = 2**N - 3**s
C = []
for r in range(N):
    v = 0
    for j in range(N):
        if (j*s-r) % N == 0 or (j*s-r) % N > N-s:
            v = 3*v + 2**j
    C.append(v)
assert C[0] == 364625035073295549935
assert 867*D < C[0] and C[-1] < 2559*D
assert all(b-a > 14*D for a, b in zip(C, C[1:]))
for i, a in enumerate(C):
    assert 2*C[(i-s)%N] == (3*a+D if a%2 else a)
for q in (3, 4, 5, 8, 16, 32, 64):
    Y = [a for i, a in enumerate(C)
         if all(C[(i-j*s)%N] > a for j in range(1,q+1))]
    labels = {a*pow(D,-1,2**q) % 2**q for a in Y}
    assert len(labels) == 1
    print(q, len(Y), labels.pop())
```

## 4. A short test at the cycle minimum

Write $U_j=\lceil j\beta\rceil$ and $h_j=U_j-j\beta$.
Suppose a minimum has prefix counts $U_1,\ldots,U_{J-1}$
and first deviates **upward** at $J$, so it replaces a zero
by a one. If $h_J$ is not a new record low, then there are
two distinct survivor labels at some length strictly below $J$.

Indeed let $i$ minimize $h_1,\ldots,h_{J-1}$. For every
$1\le k\le J-i$ we have $h_{i+k}>h_i$, so
$U_{i+k}-U_i=U_k$ by taking the difference of these ceilings.
The start at offset $i$ has this positive-margin word through
$J-i-1$ and takes an extra odd decision at the next step.
It and the minimum both survive $J-i$ and have different words.

The first possible indices escaping this argument are the record
indices $3,11,19,\ldots$. Index 3 would give a run of three odd
inputs. If every length had just one surviving label, this would
force every occurrence of 11 to continue with 1, since both
110 and 111 survive three decisions. That would force a cycle
of all ones, which has no positive fixed point.

The rational family shows what integrality contributes to the
argument. Arbitrarily separated real values with honest cyclic
predecessors and matching parity decisions can still have the
same residue at every horizon where both survive. The integer
proof exploits the bound on how many *different* small positive
integers can share a sufficiently long word.
