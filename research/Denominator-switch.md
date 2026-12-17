# One adjacent swap changes almost all denominator bits

16 December 2026 · [Python certificate](../experiments/denominator_switch.py)
· [Large integer check](../experiments/denominator_full.cpp)
· [Complementary cancellations](Rank-cyclotomic-mask.md)

Consider the odd-step maps $x\mapsto(3x+1)/2^a$, with $a$ chosen
to give an odd rational (odd numerator and denominator). For a word
of $s$ steps with prefix halving counts $A_j$, set
$$
 N=A_s,\qquad D=2^N-3^s>0,\qquad
 C=\sum_{j<s}2^{A_j}3^{s-1-j}.
$$
The rational return is $C/D$, with reduced denominator
$h=D/\gcd(C,D)$. Each rotation has odd numerator prime to three.
The identity $2^{a_j}C_{j+1}=3C_j+D$ for rotated numerators gives
the prescribed exponents and the same reduced denominator everywhere.

**Theorem.** For infinitely many count pairs with
$N-s\log_2 3\to0^+$ there are two primitive returns using only
exponents one and two, differing by a single adjacent swap $12\to21$,
for which
$$
 \log_2 h=N^{1/2+o(1)},\qquad
 \log_2 h'=N-O(\sqrt N\,(\log N)^5).
$$
Both minima are within $2^{-\Omega(\sqrt N)}$ of the same positive
integer $m\to\infty$. The same $\gg\log N$ odd steps on either
side of the minima work on the integer $m$ in the forward and
backward directions, with every exposed state except the center
strictly above $m$. The prime-index products on that integer arc
can simultaneously retain a fraction $1-o(1)$ of log size.

Both rational cycles have nontrivial denominators. This is an
obstruction to predicting the *amount* of cancellation from drift,
a real approximation to the minimum and local tests on its two sides.
It does not establish that either example passes every known
necessary condition for an integer cycle.

## 1. An exact identity for changing blocks

Choose $U=2^a>V=3^b$ with $\gcd(a,b)=1$, $T=U-V$. Let
$k=\prod_{i=1}^r p_i$ for $r\ge2$ distinct primes. Use $k$ blocks
each having $b$ steps and $a$ halvings, so $s=kb$, $N=ka$,
$D=U^k-V^k$. In a common block of offset $c$ designate $r+1$
disjoint pairs $12$. Swapping the pair at zero-based position $j$
increases the offset by
$$
             \Delta_i=2^{A_j+1}3^{b-j-2}.
$$
Only the weight at $j+1$ changes. The increments add independently
and each is a unit modulo $D$.

In block $t$ for $0\le t<k$, swap slot $i$ exactly when $p_i\mid t$.
Leave the extra slot untouched. For the second word swap the extra
slot in block zero only. Any least exponent period divides $kb$
and must be a multiple of $b$ by the mean $a/b$. In blocks the first
word has least period $k$ since every slot requires its own prime
period. The second has a unique extra swap. Thus both words have
least period $kb$, and determinism gives the same least period
for each rational cycle.

Let $c_t$ be the first word's block offsets and put
$$
 H_p=\frac{U^p-V^p}{T},\qquad H=\prod_i H_{p_i},\qquad
 J=\frac{D}{TH}.
$$
The $H_{p_i}$ are pairwise coprime by the Euclidean algorithm on
$U^j-V^j$ (the gcd at two exponents is the value at their gcd).
Each divides $D/T$, so $J$ is integral. It is exactly the product
of the homogeneous cyclotomic factors at composite divisors of $k$.
Summing geometric progressions at the switched positions gives
$$
 C=\sum_{t<k}c_t U^t V^{k-1-t},\qquad
 \frac{TC}{D}=c+\sum_i\frac{\Delta_i V^{p_i-1}}{H_{p_i}}
              =\frac{B}{H}.
$$
Reducing $B$ modulo each $H_{p_i}$ leaves just one term, a unit.
In particular $C=JB$ and
$$
 \gcd(C,D)=J\gcd(B,T),\qquad
 h=\frac{TH}{\gcd(B,T)}.
$$
Every prime of composite multiplicative order for $U/V$ modulo
that prime cancels completely, because it cannot divide $TH$.
No coprimality between $T,H,J$ is assumed.

The second offset satisfies $C'-C=\Delta_*V^{k-1}$, a unit modulo
$D$. Thus $\gcd(C',D)$ is coprime to $\gcd(C,D)$.
**Every prime dividing $J$ survives to its full exponent in $D$
after the swap**, even at overlaps. In particular $h'\ge J$,
while $h\ge H$. For $d>1$,
$\Phi_d(U,V)\ge V^{\varphi(d)}$ by taking products of
$|U/V-\zeta|\ge|1-\zeta|$ over primitive roots and using
$\Phi_d(1,1)\ge1$. So both lower bounds exceed one.

## 2. Large composite orders at small total drift

Take upper continued-fraction convergents $a/b$ to $\theta=\log_2 3$.
Thus $0<\epsilon=a-b\theta<1/b$. Take successive primes in
$(\log b,(\log b)^2]$ until the next would push the product
above $b/\log b$ (unsubscripted logs are natural).
The [elementary bound for the prime count](Successor-rank-loss.md#3-why-the-first-four-primes-by-cost-are-2-3-11-and-5)
gives more than enough primes, since the interval contains
$\gg(\log b)^2/\log\log b$. Consequently
$$
 b/(\log b)^3<k\le b/\log b,\quad
 r=O(\log b/\log\log b),\quad \sum_i p_i=O((\log b)^3).
$$
Now $N-s\theta=k\epsilon\to0^+$. The
[elementary logarithmic estimate](Drop-reset-height.md#1-a-sharper-elementary-height-estimate)
gives $\epsilon\gg b^{-219/20}$, so
$\log_2 D=N-O(\log b)$. Also
$\log_2(TH)=O(b(\log b)^3)$, since $H_p\le pU^{p-1}$.
The bounds in §1 and $b\ll\sqrt N(\log N)^{3/2}$ prove the
denominator estimates. Even the single level $k$ has
$(1-o(1))N$ bits, since $\varphi(k)/k\ge1-\sum_i 1/p_i\to1$.

## 3. Fitting the real and integer minima

Here are the details adapting the [balanced construction](Successor-balanced.md)
to vanishing drift and unequal offsets. Set
$t_0=\lfloor\log b/\log9\rfloor$, $F_j=\lfloor j\theta\rfloor$
for $0\le j<b$, $F_b=a$. All increments are one or two for large
$b$, including the last because $\epsilon<2-\theta$.
Fix the first and last $t_0$ increments. Choose an integer $m$ in
$$
                b/6 < 3mT/V < b/5 .
$$
The interval has length $bV/(90T)\gg b^2$. The first increments
specify one class modulo $2^{F_{t_0}+1}$ by imposing terminal
oddness in the forward formula. The last, inverted from $m$,
specify one class modulo $3^{t_0}$. Choose a lift modulo
$3^{t_0+1}$ keeping the earliest predecessor prime to three.
All exposed states are then units at two and three.

For each prime $5\le P\le\sqrt{t_0}$ avoid the at most $2t_0+1$
classes making an exposed state zero modulo $P^e$, where $e$ is
minimal with $P^e>2t_0+1$. This works since the slopes are units.
The total CRT modulus is at most
$9^{t_0}\exp(O(\sqrt{t_0}\log t_0))=b^{1+o(1)}$.
Forward proper slopes exceed one. Backward slopes lie between
$U/V$ and $2U/V$, so the backward states exceed $m$ by at least
$mT/V-O(t_0)>0$, using bounded ratios of partial slopes.
The small-prime part of each state has log
$O(\sqrt{t_0}\log t_0)=o(\log m)$. The larger primes satisfy
$\log\pi(P)/\log P\to1$ uniformly as the cutoff grows. This proves
the claim about $R(z)=\prod_{P^e\parallel z}\pi(P)^e$.
Only the integer arc is asserted to have this property here.

Put $L=\lfloor b/10\rfloor$, $\rho=8/9$. For
$t_0\le K\le\lfloor b/2\rfloor$ take $K$ floor increments,
then $(12)^L1^u2^v$, then the fixed suffix, where
$$
 w=u+v=b-t_0-K-2L,\qquad
 v=F_{b-t_0}-F_K-3L-w=(\theta-1)w+(2\theta-3)L+O(1).
$$
Both runs are positive since $w\ge0.3b-t_0$.
Every proper nonempty prefix has weight $2^{A_j}/3^j<1$.
The pairs shrink it by $\rho$ and the final runs decrease then
increase it back to the floor-rule weight.

Let $S_K=\sum_{j<b}2^{A_j}/3^j=3c/V$ for this block. Geometric
sums give $S_{t_0}\le2t_0+21$, and
$S_{\lfloor b/2\rfloor}\ge\lfloor b/2\rfloor/2$.
Choose an adjacent crossing $S_K\le3mT/V<S_{K+1}$.
The next floor increment must be two, since moving a trailing
one ahead of the pairs would decrease the sum.
Thus $w_0=2^{F_K}/3^K<3/4$, allowing each pair to be swapped
independently without losing the strict prefix bound.

Pair $j$ adds $(2/3)w_0\rho^j$ to the sum, starting at zero.
After the first $K$ increments the next candidate starts with
$(21)^L2\,1^u2^{v-1}$ before the suffix. Its sum exceeds the
fully swapped sum by at most $2w_0\rho^L$ by summing the shifted
ones. Thus the infinite sum of swap weights $6w_0$ covers the
target difference. Choose the first $\lfloor L/2\rfloor$ swaps
greedily from below. Each weight is smaller than the remaining
infinite tail, so any subsequent assignment leaves
$$
             |c_t/T-m|\le (2V/T)\rho^{\lfloor L/2\rfloor}
                         =2^{-\Omega(b)} .
$$
There are enough unused pairs for §1. Each block acts by
$x\mapsto(V/U)x+(1-V/U)c_t/T$. The smallest and largest boundary
values are trapped in the interval just proved by convexity.
All internal values exceed their own starting boundary by
the prefix test. Therefore each cycle has its minimum at a
boundary, where both prescribed exteriors agree with the word
around the integer $m$. The rational and integer states are
distinct even there.

## 4. Exact examples

Run from the repository root, with GMP for the optional larger test.

~~~sh
python3 experiments/denominator_switch.py
g++ -std=c++17 -O3 -Wall -Wextra experiments/denominator_full.cpp -lgmpxx -lgmp -o /tmp/denfull
python3 experiments/denominator_switch.py --gmp-input | /tmp/denfull
~~~

Both tests use $a=24727$, $b=15601$, $m=47754235$, six steps
each way, $K=3588$, and zero-based slots $5148,5150,5152$.
The absolute minimum error is strictly below $2^{-116}$ in both
versions. The finite tests certify the exterior and real fit,
without the optional high-rank requirement.

| Slot periods | Odd steps | Halvings | Bits of $D$ | Bits of $h$ | Bits of $h'$ |
|---|---:|---:|---:|---:|---:|
| 5 and 7 | 546035 | 865445 | 865435 | 271987 | 865435 |
| 23 and 83 | 29782309 | 47203843 | 47203839 | 2596328 | 47203839 |

For 23 and 83, $J=\Phi_{1909}(U,V)$ has 44,607,508 bits.
The first gcd is $5J$, the second exactly one. The C++ test
builds both full offsets by composition, checks the first
division by $J$ exactly, verifies the unit difference and computes
the remaining gcds. These periods were chosen deliberately.
The separate [83-cycle count](Denominator-83.md) uses 23 and 83
as factors of the return denominator itself.
