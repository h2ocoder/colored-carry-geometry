# The five-step square at 23

16 December 2026 · [Exact certificate](../experiments/drop_index_square.py)
· [Return census](Drop-index-returns.md) · [First appearances](Drop-first-appearances.md)
· [Prime compatibility graph](Drop-stride-chains.md)

Write $P(j)$ for the $j$th prime and $T$ for shortened Collatz
(halve once, first applying $3x+1$ if odd). A prime-index edge
can commute with several Collatz decisions **at the same time**.

~~~mermaid
flowchart LR
    a["23"] -->|23rd prime| b["83"]
    a -->|5 shortened steps| c["20"]
    b -->|5 shortened steps| d["71"]
    c -->|20th prime| d
    e["27"] -->|5 shortened steps| d
~~~

Specifically $T^5(P(23))=P(T^5(23))=T^5(27)=71$.
Both prime lookups can be
reversed by **exactly 59 shortened steps with 36 odd inputs**.
In symbols $T^{59}(83)=23$ and $T^{59}(71)=20$. Each is the
first time its trajectory is at or below its index. These are
the **only two** such index returns with those counts, over
all indices. Only the first index is prime.

## 1. Three tracks and ten first appearances

The first five shortened decisions are explicit.

| Start | Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
|---:|---:|---:|---:|---:|---:|
| 23 | 35 | 53 | 80 | 40 | 20 |
| 83 | 125 | 188 | 94 | 47 | 71 |
| 27 | 41 | 62 | 31 | 47 | 71 |

With $D$ the first strict drop, the two return paths read
$$
 83\xrightarrow{D}47\xrightarrow{D}46\xrightarrow{D}23,\qquad
 71\xrightarrow{D}61\xrightarrow{D}46\xrightarrow{D}23\xrightarrow{D}20 .
$$
Each arrow is a complete first drop. From 27 the
first drop is straight to 23. At **step 14** before that drop
we also find $T^{14}(27)=103=P(27)$.

Exactly ten states through this first descent of 27 are the
**smallest starts of their own ordinary first-drop length**.

| Shortened step from 27 | 0 | 3 | 4 | 5 | 11 | 14 | 15 | 26 | 27 | 30 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Start | 27 | 31 | 47 | 71 | 91 | 103 | 155 | 167 | 251 | 283 |
| Ordinary length | 96 | 91 | 88 | 83 | 73 | 68 | 65 | 47 | 44 | 39 |

The checker determines
the actual first member of every length encountered by scanning
all starts up to the largest shortened state on the segment.
If an intermediate unshortened even state is included it has
ordinary length one, whose first member is 2.

## 2. An entire family with only one prime-index match

For every $x\equiv11\bmod16$, parity words $1101$ from $x$
and $1100$ from $3x+2$ give
$$
                 T^4(x)=T^4(3x+2)=(27x+23)/16 .
$$
Thus the merger itself has a simple infinite explanation.
More specifically, for $t\ge0$ put
$$
\begin{aligned}
 x&=27+2^{59}t,\qquad x'=31+9\cdot2^{56}t,\qquad p=3x+2,\\
 b&=47+27\cdot2^{55}t,\qquad y=23+3^{37}t .
\end{aligned}
$$
Then $D(x)=D(x')=y$, whereas $p$ follows the strict record
sequence $p,b,2y,y$. The checker verifies that the original
words from 27, 31, 83 and 47 all have proper prefix slopes
above one and final slope below one. The respective parity
lengths are 59, 56, 4 and 54, with odd counts 37, 35, 2 and 34.
Consequently the displayed lifts preserve each word and give
the indicated landings by the affine formula.

The progression $p=83+3\cdot2^{59}t$ contains infinitely many
primes by Dirichlet. But $p=P(y)$ holds **only at $t=0$**.
Indeed $p<4y$ throughout, so the next argument rules out all
$t\ge1$. No primality assumption on $x$ or $y$ is needed.

## 3. A finite global certificate

Since $\varphi(210)=48$, counting reduced classes and the four
small primes gives $\pi(z)\le 48z/210+52$. Thus $P(n)\le4n$
implies $n\le606$. For $n\ge2$ the complete lists in this
window are as follows.

* $P(n)$ occurs on the path from $n$ before its first strict
  drop precisely at $n=3,7,27$, after 1, 2, 14 steps respectively.
* Starting from $P(n)$, the first value at most $n$ equals
  $n$ precisely at $2,4,5,10,14,19,20,23$.

A return with $(k,s)=(59,36)$ forces $P(n)<(2^{59}/3^{36})n<4n$
by positivity of the affine offset, so the second list suffices
for the uniqueness assertion. The [larger census](Drop-index-returns.md)
finds no further upward links through $n=50,000,000$.
That last cutoff imposes no restriction above it.

## 4. Long-term obstruction to a synchronized square

For a positive integer $k$ suppose $m=T^k(n)$ and
$P(m)=T^k(P(n))$. Then as $n$ grows,
$$
             k\ \ge\ \tfrac23\log_2(n\log n)-O(1).
$$
Here and below unmarked logs are natural. More precisely, fix
$0<\beta<1$ and require $k\le\beta\log_2 n$. For all sufficiently
large solutions the path from $n$ uses a **positive** number
$j$ of extra odd steps over the path from $P(n)$. For
$b=3^{-j}$ one must have
$$
            m=(1+o(1))\,b^{-1}e^{1-b}n^b(\log n)^{b-1}.       \tag{1}
$$
Only finitely many $j$ are possible for fixed $\beta$. These
are necessary conditions, with no assertion of existence.

**Proof.** Every intermediate state is at least $n2^{-k}\ge
n^{1-\beta}$. Write $F(n)=P(n)/n$. Multiplying ratios and
bounding the sum of $\log(1+1/(3x))$ over odd inputs yields
$$
 \frac{F(m)}{F(n)}=3^{-j}\big(1+O(k n^{\beta-1})\big),\quad
 n^{1-\beta}\le m\le n^{1+\beta\log_2(3/2)+o(1)} .
$$
Here $j$ is initially signed. The prime number theorem gives
$F(n)=\log n+\log\log n-1+o(1)$ as in the
[location estimate](Drop-index-returns.md). Thus $3^{-j}$ is
bounded below by a positive constant and above by $2$ for
large $n$. This proves boundedness and $j\ge0$.

To exclude $j=0$, set $L(x)=\operatorname{li}^{-1}(x)$ on
the increasing large branch and $G(x)=L(x)/x$. The
[prime number theorem with error term](https://arxiv.org/pdf/2206.12557)
gives $F(x)=G(x)+O((\log x)^{-13})$ on integers by inversion,
using $\operatorname{li}'(t)=1/\log t$ and the error
$O(t/\log^{16}t)$ for $\pi(t)$. Also
$xG'(x)=\log L(x)-G(x)=1+o(1)$ by the first two terms of
$\operatorname{li}$. Thus $j=0$ would imply
$|\log(m/n)|\ll(\log n)^{-13}$. But if $s$ is the odd count
from $n$, the [two-log bound](Drop-reset-height.md) gives
$$
 |\log(m/n)|=|s\log3-k\log2+O(k n^{\beta-1})|
                  \gg (\log n)^{-11},
$$
including the immediate case $s=0$. This is impossible.

Finally $F(m)=b F(n)+o(1)$ gives $\log m\sim b\log n$ and
$\log\log m=\log\log n+\log b+o(1)$. Substitution yields (1).
Now use $\beta=3/4$. Larger $k$ already satisfy the claimed
lower bound. Otherwise $m\ll n^{1/3}(\log n)^{-2/3}$ by (1)
and $m\ge n2^{-k}$ proves it.

Run `python3 experiments/drop_index_square.py` for the finite
certificate. The only extra edges used to make graph loops here
are prime lookups. No nontrivial Collatz cycle follows.
