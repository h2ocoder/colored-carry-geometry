# When a prime drops back to its own index

16 December 2026 · [Exact census](../experiments/drop_index_returns.cpp)
· [Prime and index meetings](Prime-index-meetings.md)
· [Stride factors](Drop-prime-indices.md)

Put $P(n)=p_n$, $P(1)=2$, and let $D(x)$ be the first value
strictly below $x$ on its Collatz orbit, when there is one.
Draw both kinds of arrows. Call $n$ a return index here if
$D^b(P(n))=n$ for some $b\ge1$. This closes a loop using one
prime-index arrow. It supplies no Collatz cycle.

## 1. A second role for the pair 23 and 83

| Index $n$ | Strict record drops from $P(n)$ to $n$ | Shortened steps $k$ | Odd steps $s$ |
|---:|---|---:|---:|
| 5 | $11\to10\to5$ | 6 | 3 |
| 19 | $67\to38\to19$ | 5 | 2 |
| 23 | $83\to47\to46\to23$ | 59 | 36 |
| 61 | $283\to244\to122\to61$ | 26 | 15 |
| 227 | $1433\to1075\to605\to454\to227$ | 9 | 4 |

The first three pairs also occur together as factors of first-drop
gap strides at lengths 368, 78 and 19 respectively. That comparison
is exploratory. The [stride construction](Drop-prime-indices.md)
makes *every* fixed pair of primes greater than 3 divide some stride.

The checker finds **35** return indices in $2\le n\le50,000,000$.
The prime ones are precisely
$$
         2,5,19,23,61,227,19997,308951,1323577 .
$$
It stops at the first state $\le n$ starting from $P(n)$. The test
is exact because such a state equals $n$ precisely when $n$ is a
strict record. Each tested path reached the threshold.

In the other direction only **3, 7 and 27** reach $P(n)$
from $n$ before their first drop in this census. The checker
traces each initial descent and tests for $P(n)$ on the way.
[The five-step square](Drop-index-square.md) proves the smaller
window $P(n)\le4n$ exhaustively and shows how 27 meets the
two returns at indices 20 and 23.

A different question asks if the two arrows commute. In the same
range $D(P(n))=P(D(n))$ occurs only at 2. With two drops on each
side, $D^2(P(n))=P(D^2(n))$ occurs exactly at $3,71,394,1817$
where both sides are defined. For instance $71\to61\to46$ and
$353\to265\to199$ with $353=P(71)$ and $199=P(46)$.

## 2. Predicting *where* returns with fixed counts can occur

For each return take $k$ shortened steps from $p=P(n)$ to $n$,
counting $s$ odd inputs. Write $T(x)=(3x+1)/2$ at odd $x$ and
$T(x)=x/2$ otherwise. Put $R=2^k/3^s$. Then
$$
  0<\log R-\log(p/n)
     =\sum_{\substack{0\le t<k\\T^t(p)\text{ odd}}}
       \log\left(1+\frac{1}{3T^t(p)}\right)
     <\frac{s}{3n}.                                             \tag{1}
$$
This is exact by multiplying the step ratios. All states before
the endpoint exceed $n$ and the starting prime is odd for $n\ge2$.
Unmarked logarithms here are natural.

As $n\to\infty$ along returns with $k\le\sqrt n$, the necessary location is
$$
 \boxed{\displaystyle n=\frac{e^{R+1}}R
                   \left(1+\frac1R+O(R^{-2})\right).}           \tag{2}
$$
Indeed put $L=\log p$. The [prime number theorem with error
term](https://arxiv.org/pdf/2206.12557) and expansion of the logarithmic
integral give $n=(p/L)(1+1/L+2/L^2+O(L^{-3}))$. Hence
$R=L-1-1/L+O(L^{-2})$ by (1). Inverting gives
$L=R+1+1/R+O(R^{-2})$. Substitute this in $n=(p/R)\exp(O(k/n))$.

| $(k,s)$ | Two displayed terms of (2), rounded | Actual return indices in the census |
|---|---:|---|
| $(13,6)$ | 19,997 | 19,996 and 19,997 |
| $(7,2)$ | 307,235 | 308,951, 308,975 and 308,978 |
| $(15,7)$ | 622,046 | 627,625 and 627,626 |
| $(12,5)$ | 3,572,926 | 3,602,674, 3,602,675 and 3,602,887 |
| $(9,3)$ | 25,954,775 | 26,155,994 |

The two-term estimate is illustrative. The agreement to one unit
in the first row exceeds the precision justified by the error term.
No existence is inferred from (2).

**Exact test when $s=2$.** For $p=P(n)$, $n\ge2$, a return with
$k$ steps and two odd inputs occurs exactly when
$$
                   2^k n-9p-3=2^r,\qquad 1\le r\le k-2 .
$$
Indeed $r$ is the position of the second odd input counting from
zero, and the affine numerator is $9p+3+2^r$. Conversely the
equation forces $(3p+1)/2^r=(2^{k-r}n-1)/3$ odd, exceeding $n$.
After that odd input the remaining steps halve to $n$. Necessity
of $k-r\ge2$ follows from the same strict inequality. For the
three $(7,2)$ entries above $r=2,4,2$ respectively.

## 3. Short returns synchronize, but consecutive prime links separate

For all sufficiently large $X$, within $X\le n\le2X$ all returns
of length
$$
                    k\le c(\log X)^{1/11}
$$
share **one** $(k,s)$ pair, if there are any, for a sufficiently
small absolute $c>0$. In fact $R=\log n+\log\log n-1+o(1)$ by
§2, so two such $\log R$ differ by $O(1/\log X)$. For distinct
count pairs of length at most $K$ their difference is bounded below by
$$
       |(k-k')\log2-(s-s')\log3|\gg K^{-11}
$$
by the [elementary logarithmic bound](Drop-reset-height.md).
The case $s=s'$ is immediate. Choosing $c$ small gives the claim.

Now let $n$ and $P(n)$ **both** be return indices. For all
sufficiently large $n$, at least one of the two returns takes more than
$$
                   c'\left(\frac{\log n}{\log\log n}\right)^{1/11}
$$
shortened steps for some absolute $c'>0$. Otherwise the difference
of their $\log R$ values is $O(\log\log n/\log n)$, forcing identical
counts by the same comparison with $c'$ small. Yet their $R$ values
differ by $(1+o(1))\log\log n$, by applying the asymptotic in this
section at both indices. This contradiction concerns fast returns.
It does not exclude slower ones.

## 4. An upper bound with no time limit

Write $H_2(t)=-t\log_2 t-(1-t)\log_2(1-t)$. The number of return
indices at most $X$ is
$$
             \le X^{H_2(\log_3 2)+o(1)}=O(X^{0.95}).
$$
To prove this work on $X\le n<2X$ and let $B=\lfloor\log_2 X\rfloor$.
For $k\le B$, apply the [prime spacing estimate (1)](Prime-index-meetings.md)
to $\log(p/\pi(p))$ at $p=P(n)\asymp Y=X\log X$, using $\pi$
for the prime count. For each pair of counts, (1) above restricts
this quantity to width $O(B/X)$. Thus the eligible primes have
diameter $O(Y^{7/10}+(B/X)Y\log Y)$ by the spacing estimate,
whose input on short intervals is [Guth and Maynard, Corollary
1.3](https://arxiv.org/pdf/2405.20552). Even counting all integers
in each diameter over $O(B^2)$ pairs gives $X^{0.7+o(1)}$.

For $k>B$ the first $B$ steps remain above $n$. If $t$ of these
inputs are odd, the ratio calculation gives
$$
             X<T^B(p)\le p\cdot3^t 2^{-B}\exp(B/(3X)).
$$
Thus $t\ge B\log_3 2-O(\log\log X)$. There are at most
$2^{B H_2(\log_3 2)+o(B)}$ binary prefixes by the binomial bound,
since $\log_3 2>1/2$. Each fixes one residue class of $p\bmod2^B$
by parity lifting and hence gives $O(\log X)$ possible starts.
Summing dyadically proves the bound. No assumption on convergence
of the other paths is needed.

## 5. Is there an excess at prime indices?

For prime targets $5\le n\le50000$ the test asks whether the
given starting value strictly above $n$ has $n$ as a record.
There are 5,131 targets. Write $p_j=n$.

| Starting value | Hits |
|---|---:|
| $P(n)$ | 6 |
| $P(p_{j-1})$ | 3 |
| $P(p_{j+1})$ | 4 |
| $P(n-1)$ | 3 |
| $P(n+1)$ | 2 |

To preserve both marginal lists, group the targets in increasing
blocks of 32 (last block of 11), and rotate the starting values
$P(n)$ within each block by a common shift. For shifts 1 through
31 the counts range from 2 to 8, with 15 of 31 at least 6. These
controls are deterministic and dependent. Some small starts in
the shifted samples are at or below their targets and count as
misses. The experiment provides little evidence of an aggregate
excess. The localization proof explains why multiple nearby hits
can occur with the same counts, conditional on returns existing.

Run from the repository root with assertions implemented as runtime
checks. The segmented sieve and trajectories use integer arithmetic.

~~~bash
g++ -O3 -std=c++17 experiments/drop_index_returns.cpp -o /tmp/drop-index-returns
/tmp/drop-index-returns
~~~
