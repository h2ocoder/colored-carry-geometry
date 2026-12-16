# How soon can a prime factor change commute with a first drop?

16 December 2026 · [Offset census](../experiments/drop_factor_pairs.py)
· [Two-logarithm bound](Drop-reset-height.md)

Let $D(x)$ be the first strictly smaller value on the positive
Collatz path from $x$. Count shortened bits with each odd operation
paired with its forced halving. For a prime $p\ge5$, let $q=P(p)$
be the $p$th prime. Suppose for positive integers $a,b$ with $a$ odd
$$
                       D(pa)=pb,\qquad D(qa)=qb .
$$
Both drops must exist. Even $a$ would give the automatic halving.
We impose **no matching of the lengths, words or odd counts**.
Write $S$ for the larger of the two numbers of odd inputs.
Unmarked logs are natural.

* As $p$ grows, $S\ge(6\log 2-o(1))\log p$, uniformly over $a,b$.
* For $23\to83$ the exact minimum of $S$ is 21, and the minimum
  of the larger ordinary length is 55. At $S=21$ both drops
  necessarily have 34 shortened bits.

## 1. Why short drops must have identical counts

For a first drop $x\to d$ with $s$ ones and $k$ bits, telescoping
the ratios gives
$$
  0<\log(d/x)-(s\log3-k\log2)
     =\sum_{z\ {\rm odd\ input}}\log(1+1/(3z))\le s/(3x).
$$
The bound also holds at each prefix, with the correction zero
if it contains no odd inputs. Here $d/x=b/a$ on both paths.
So the two log slopes differ by at most $S/(3pa)$. Distinct
count pairs would give a difference $\gg S^{-11}$ by the
[elementary two-logarithm estimate](Drop-reset-height.md),
with the equal-odd-count case immediate. Hence either the counts
agree or $S\gg(pa)^{1/12}$.

For the asserted asymptotic it suffices to treat $S\le5\log p$.
Then the counts agree for large $p$, and no proper nonempty
prefix can have slope below one. Otherwise its negative log
slope has magnitude $\gg S^{-11}$, too large for the correction
to keep the prefix above its starting value. Equality of the
pure slope to one is impossible. The last bit is zero and the
final slope is below one, so $k=\lceil s\log_2 3\rceil$.

## 2. The largest possible offset

With $\alpha=\log_2 3$ and zero-based odd positions $j_t$,
$0\le t<s$, the affine offset $C=2^k d-3^s x$ satisfies
$$
  1-(2/3)^s\ \le\
  \frac{C}{3^s}=\frac13\sum_{t=0}^{s-1}2^{j_t-t\alpha}
   \ \le\ \frac13\sum_{t=0}^{s-1}2^{-\{t\alpha\}} .
$$
Indeed $j_t\ge t$ and $j_t\le\lfloor t\alpha\rfloor$ by the prefix
bound. The two extreme position lists attain the offset bounds
as parity words. The right side is $s/(6\log 2)+o(s)$ by
irrational rotation. The offsets have ratio exactly $q/p$ since
both have the same counts and endpoint scaling. Now
$q/p\sim\log p$ by the prime number theorem, forcing $s\to\infty$
and proving the asymptotic claim.

**Pair carry.** For $D(p^2a)=p^2 b$, $D(qa)=qb$ the same argument
forces either matching counts or $S\gg(qa)^{1/12}$ for large $p$.
With matching counts one even has $S\ge(6\log 2-o(1))p^2/q$.
Indeed assume $S=s\le5p^2/q$. The prefix correction is at most
$s/(3q)=o(1)$, so $j_t\le t\alpha+o(1)$ uniformly. The upper
sum in the display can increase only by $o(s)$, since the
fractional parts within $o(1)$ of 1 have density tending to zero.
Here $s$ must grow since even the crude bound
$C/3^s\le(s/3)\exp(s/(3q))$ rules out unbounded offset ratios
at bounded $s$.

## 3. Exact minima even with independent lengths

Suppose $S\le21$. Every nonzero $i\log3-j\log2$ with
$|i|\le21$ and integral $j$ has magnitude greater than $1/75$.
For $i>0$ test only the adjacent powers of two by the integer
inequality below, using $|\log(x/y)|\ge |x-y|/\max(x,y)$.
The other cases follow by signs or directly.

~~~python
for i in range(1, 22):
    v = 3**i
    for j in (v.bit_length()-1, v.bit_length()):
        u = 2**j
        assert 75*abs(u-v) > max(u, v)
~~~

For either substitution $r\to P(r)$ or $r^2\to P(r)$ write $p,q$
for the two factors, where $r$ is prime. The labels 2 and 3
are excluded by odd starts and the fact that a drop from an
odd start cannot land at a multiple of three. Suppose
$\min(p,q)a>525$. Then $21/(3\min(p,q)a)<1/75$.
The same comparison as in §1 forces identical counts and
a first slope crossing on the final bit. If the smaller
start is at most 525 then $r\le525$ since $P(r)>r$.
The checker tests every odd cofactor in this finite range,
stopping each path at the first drop or the 22nd odd input.
None give the required ratio within the budget.

The [offset census](Drop-factor-pairs.md) thus proves all
three minima on odd starts even allowing independent clocks.

| Search | Least possible larger odd count | Least possible larger ordinary length |
|---|---:|---:|
| Any prime square carry $r^2\to P(r)$, attained at $49\to17$ | 16 | 42 |
| Any prime link $r\to P(r)$, attained at $29\to109$ | 20 | 52 |
| Specifically $23\to83$ | 21 | 55 |

Indeed a drop with $s$ odd inputs has $k>s\alpha$, and the
examples attain $k=\lceil s\alpha\rceil$. The whole argument uses
a fixed finite count range for the exact minima. It does not
classify prime links above that range.

## 4. A stronger bound for almost all prime factors

Among primes $p\le X$, at most $O(X^{0.94})$ can have a prime-index
replacement $p\to P(p)$ with $S\le4.28\log p$. This counts possible factors,
regardless of how many multipliers $a$ realize each swap.

On $X/2<p\le X$ use §1 and write $A_s$ for the upper sum in §2,
$E=A_s-C/3^s$ for the loss from that maximum. Use the word on
the $q$ side. Its offset is divisible by $q$ and
$C/3^s\ge(q/p)(1-(2/3)^s)\ge(1-o(1))\log X$. We bound the
number of possible words by weighting each by $2^{-36E}$.

Set $e_t=\lfloor t\alpha\rfloor-j_t$. These nonnegative integers
start at zero and increase by at most one per step. Every positive
entry costs at least $1/12$ in $E$. The first entry of any positive
run must have $\lfloor t\alpha\rfloor-\lfloor(t-1)\alpha\rfloor=2$,
so $\{t\alpha\}<\alpha-1$ and the cost is at least $1/9$.
Thus a run of length $l$ weighs at most $8^{-l}/2$. There are
at most $C_l$ such run shapes, where $C_l$ is the Catalan number. To see this,
take the entries as the heights immediately after successive
up-steps of a Dyck path, filling in the uniquely determined
down-steps. Ignoring overlaps and all other restrictions, each
of $(\alpha-1)s+O(1)$ potential run starts contributes at most
$$
               1+\tfrac12\sum_{l\ge1}C_l8^{-l}=5/2-\sqrt2
$$
to the product bounding the weight sum.

Each eligible word weighs at least
$2^{-36(A_s-(1-o(1))\log X)}$. Since $A_s=s/(6\log2)+o(s)$,
the count over all eligible $s$ is bounded by $X^{b+o(1)}$, where
$$
      b=4.28\left(6+(\alpha-1)\log(5/2-\sqrt2)\right)-36\log2<0.94 .
$$
For numerical slack the [integer checker](../experiments/drop_factor_swaps.py)
uses $\alpha<1.585$, $\log2>0.69314$ and
$\log(5/2-\sqrt2)<0.0824$ via a power comparison, a partial
sum for $2\operatorname{arctanh}(1/3)$ and a cubic lower bound
for the exponential. Each offset has size $\le X^{O(1)}$, so has only $O(1)$ possible
prime factors $q>X/2$. Each $q$ determines its index $p$. Sum
the dyadic ranges to conclude.
