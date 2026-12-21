# A lower bound on independent shifts of a positive cycle

21 December 2026 · [Three-shift argument](Three-shifts.md) · [Eight-state cube](E8-parity-cubes.md) · [Cyclic tensor](Adelic-cycles.md) · [Certificate](../experiments/cycle_rank_certificate.py) · [Sieve](../experiments/cycle_rank_sieve.cpp) · [Results](../experiments/cycle_rank_results.json)

**Claim, with an explicit size hypothesis.** Suppose a sequence of
positive integers has least period $n$ under
$2x_{t+1}=3^{a_t}x_t+qa_t$, where $q>0$ is odd and $a_t=x_t\bmod2$.
If its minimum $m$ satisfies $m/q\ge 2^{71}$, then

$$
 r=\operatorname{rank}_{\mathbb Q}(x_{i+j})_{0\le i,j<n}
                    \ \ge\ 4\,816\,416.                     \tag{1}
$$

This counts independent shifts, a quantity that can be far smaller than the period. By Fourier inversion it
is the number of nonzero frequencies and the order of the least
rational homogeneous recurrence. The [three-site tensor](Adelic-cycles.md)
$T_{ijk}=x_{i+j+k}$ then has geometric value
$\tfrac32\log_2 r>33.29$ bits, using the cited arithmetic tensor
geometry theorem. The rank estimate itself uses no tensor comparison.

For $q=1$, applying this to every nontrivial positive integer cycle uses
[Barina's published verification](https://doi.org/10.1007/s11227-025-07337-0)
below $2^{71}$. That external computation was **not repeated** here.
The derivation of (1) consists of paper arguments and a finite
integer calculation. Lean verifies the two-shift lemma and [local components of the
cube proof](../lean/ColoredCarry/CubeParity.lean), the
[Walsh transition](../lean/ColoredCarry/WalshStep.lean),
[signed-power rigidity](../lean/ColoredCarry/SignedPowers.lean) and
[the quarter-period lemma](../lean/ColoredCarry/QuarterSpectrum.lean).
Independent review of the three-shift argument and the
numerical certificate is welcome.

## 1. Two ways to count the same frequencies

Write $s=\sum_{t=0}^{n-1} a_t$ and reduce $s/n=A/B$. For each prime
power $P_i=p_i^{v_{p_i}(B)}$ in $B$ put $u_i=\varphi(P_i)$. Use just
the indices $I$ with $u_i\ge4$. Define $U=\sum_I u_i$ and let $e_j$
be the elementary symmetric sum of degree $j$ on this list, zero
when fewer than $j$ entries are present. All sums use distinct indices,
even when weights coincide.

Say a set of indices is covered when some active order is divisible
by each of its $P_i$. The [mixed-shift lemma](Adelic-cycles.md#4-a-lower-bound-on-r-forced-by-the-actual-branches)
implies that all singletons and all pairs are covered. The
[three-shift theorem](Three-shifts.md) says that **every triple** is
covered. It uses the [lattice transition](E8-parity-cubes.md) to
control boundaries of blocks with different parity patterns.
The full powers in the triple assertion refer to $B$. The explicit
rational control with $(n,s)=(180,90)$ has no active order 180,
although 180 has just three distinct prime divisors. Its reduced
denominator is two. See also the [four-direction control](Four-shifts.md#5-a-test-that-fails-without-reduction).

An active order $d$ accounts for exactly $\varphi(d)$ frequencies
by rationality. The constant frequency occurs by positivity.
If $d$ covers $l$ selected prime powers, $\varphi(d)$ is at least
the product of their $l$ weights. For $l\ge3$ the sum of their
triple products is at most that product. Indeed the ratio is at most
$\binom l3/4^{l-3}\le1$. The analogous pair bound uses
$\binom l2/4^{l-2}\le1$ for $l\ge2$. Thus when $r-1\le K$,

$$
       \max_{i\in I}u_i\le K,\qquad e_2\le K,\qquad e_3\le K . \tag{2}
$$

The maximum of the empty list is taken to be zero. The three bounds
are separate. We never sum a pair and a triple charged to the same
frequency.

### A separate contribution from the two-part

Put $z=2^{v_2(B)}$. In addition to the triple count, we can charge

$$
 r\ge e_3+F,\qquad
 F=\begin{cases}
 z &z=1,2,\\
 1+e_2 &z=4,\\
 z+(z/4)\sum_{i\in I,\ p_i\ne2}u_i &z\ge8 .
 \end{cases}                                                \tag{3}
$$

Every order is charged at most its own totient. In checking (3) let
$P$ be the product of the selected **odd** weights covered by an
order and $U'$ their sum. Write $l$ for their number.

* For $z=1$ use the constant. For $z=2$ the two-part is not selected.
  Some active order contains the full two-part of $n$. If $s$ is odd,
  $X(1)=\sum x_t$ is odd, so each pure two-power order dividing $n$
  occurs, since $\Phi_{2^j}(1)=2$ for $j\ge1$. If $s$ is even, the
  chosen full order has at least $2P$ frequencies. At most $P$ were
  charged. In either case we have at least one extra frequency besides
  the constant.
* For $z=4$ the two-part is again omitted. For every selected odd pair
  there is an active order containing the pair and $4$ by the
  three-prime result on $B$. Its totient is at least $2P$.
  The odd triple products use at most $P$ and the odd pairs use at most
  $P$ separately. Add the constant as well.
* For $z\ge8$ the two-part has selected weight $z/2$. If $s$ is odd,
  every pure order dividing $z$ occurs as above. Separately the
  [quarter-period lemma](Quarter-spectrum.md) forces every full odd
  prime power to appear at an order whose two-part is **exactly**
  $z/2$. Such an order with $l\ge1$ has at least $(z/4)P$ frequencies.
  Only all-odd triples were charged there. For $l=1,2$, none were
  charged and $P\ge U'$. For $l\ge3$, at most $P$ were charged and
  $U'/P\le l/4^{l-1}\le1/2$. Thus $(z/4)U'$ more can be charged at
  these orders.
* If $z\ge8$ and $s$ is even, the full two-part of $n$ is at least
  $2z$. By the two-shift result every selected odd prime power
  occurs with this full two-part somewhere. Such orders have at
  least $zP$ frequencies each. Even **including** the selected
  two-part, the triple charge is at most $(z/2)P$. For $l=0,1$
  no triples were charged, and $P\ge1+U'/4$. For $l\ge2$,
  $P/2\ge1+U'/4$, since $P\ge16$ and $P\ge U'$.
  Thus we can charge $z$ once at some full order and additionally
  $(z/4)U'$ at each full order. The existence of a full order also
  follows from least period.

This argument uses the odd-count hypothesis of the quarter-period
lemma only in the odd-$s$ case. A [period-48 rational example](Quarter-spectrum.md#2-why-the-hypothesis-matters)
shows what can go wrong without it.

## 2. An exact slope interval

Let $\theta=\ln 2/\ln 3$. Multiplying the actual positive branches gives

$$
 0<n\ln2-s\ln3=\sum_{a_t=1}\ln(1+q/(3x_t))<sq/(3m).
$$

Here $s>0$ since a positive cycle cannot consist of halvings. Using
$\theta<16/25$ and $\ln3>13/12$ gives

$$
 0<\theta-A/B<1/(5\cdot 2^{71}).                            \tag{4}
$$

To avoid rounding issues take $Q=2^{90}$ and
$H=781053203922565315486087870$. The Python certificate verifies
$(H-1)/Q<\theta<H/Q$ and the preceding bounds using exact fractions.
For $\ln k$ take $x=(k-1)/(k+1)$, sum
$2\sum_{j=0}^{89}x^{2j+1}/(2j+1)$, then bound the positive tail by
$2x^{181}/(181(1-x^2))$. Thus the closed interval

$$
                 [(H-104859)/Q,\ H/Q]                      \tag{5}
$$

contains every fraction in (4). Expanding the interval and even
allowing unreduced fractions during the search is safe because **every
actual reduced denominator** must itself pass the tests.

## 3. The finite certificate

Take $K=5\,000\,000$. The [enumerator](../experiments/cycle_rank_sieve.cpp)
lists all positive integers $B$ satisfying (2) for which (5) contains
a fraction with denominator $B$. For any candidate denominator this
last condition is exactly

$$
                HB\bmod Q\ \le\ 104859 B.                    \tag{6}
$$

* Every prime power considered has $p\le K+1$, $p^a\le2K$, since
  $\varphi(p^a)\ge p^a/2$ and the omitted small weights also satisfy
  these bounds. Choose at most one power of each prime, in increasing
  prime order.
* Adding weight $w$ sends $e_j$ to $e_j+w e_{j-1}$, with $e_0=1$.
  In particular $e_2+Uw\le K$ and $e_3+e_2w\le K$. A prefix
  violating (2) cannot be rescued by adding more factors.
* The faster traversal first uses only weights at least 16. The product
  of all missing prime powers must divide $M=16\cdot9\cdot5\cdot7\cdot
  11\cdot13=720720$. If the retained product is $b$, a fraction with
  denominator $bd$, $d\mid M$, is also one with denominator $bM$.
  Test (6) on $bM$, then try every divisor $d$ coprime to $b$. Recheck
  (6) and (2), combining symmetric sums by polynomial multiplication.
* The C++ test uses the low 90 bits of an unsigned 128-bit product for
  the remainder. Before descending it checks that $104859 BM$ fits
  in this type, aborting on overflow risk. All symmetric sums used fit
  in 64 bits. Each prefix has $U\le2K$ by the single and pair bounds,
  $e_2,e_3\le K$. For example $U^2\le KU+2K$ by summing squares
  and cross products. The divisor table has at most six nonzero
  weights each below 16. Python checks the restored denominators
  with arbitrary precision integers and computes the rank floors.

The fast traversal visits 10,141,314 products before restoring small
factors. The direct traversal visits 357,653,000 denominators.
Both return exactly the following four denominators, each with a
unique numerator in (5).

| $B$ | Coprime numerator | $e_3$ | $F$ | Rank floor |
|---:|---:|---:|---:|---:|
| 92207520774814060 | 58176468359888477 | 4,816,088 | 53,909 | 4,869,997 |
| 142697590573917600 | 90032155656042559 | 4,813,712 | 2,704 | 4,816,416 |
| 276622562324442180 | none | 4,816,088 | 53,909 | reduced above |
| 560764780022351520 | 353803184471054783 | 4,870,736 | 2,720 | 4,873,456 |

The third candidate reduces to the first. If $r-1>K$ then (1)
already holds. Otherwise the table and (3) give (1). None of these
slope candidates is known here to be realized by an integer cycle.

Run from the repository root with Python 3.9+ and GCC or Clang with
C++17 and unsigned 128-bit integers. The default run takes seconds
on the development machine. The optional direct traversal takes
a few seconds longer and compares the two complete lists.

```bash
python3 experiments/cycle_rank_certificate.py > /tmp/cycle-rank.json
diff -u experiments/cycle_rank_results.json /tmp/cycle-rank.json
python3 experiments/cycle_rank_certificate.py --cross-check
```

### An independent bound without the three-axis proof

Repeat the search at $K=53\,831$ with only the single and pair
conditions of (2). Both searches are implemented by the same wrapper
using the `--pairs-only` switch of the enumerator. Drop every test of
$e_3$. All other bounds and interval tests are unchanged. Both return
an empty list, visiting 3,963,103 products before restoring small
factors and 151,621,389 in the direct traversal. Thus

$$
              r\ge 53\,833
$$

under the same size hypothesis using just the two-shift result.
No three-axis classification, quarter-period lemma or tensor
inequality enters this bound. It still uses rational Fourier
inversion and the finite calculation. For comparison the second
denominator in the table has $e_2=53\,832$, exactly one over
this smaller cap.

## 4. Consequences and scope

On a cycle, a recurrence for the complete digital record is also one for
the state, a linear combination of its bits over $\mathbb Q$. Removing
a lag-two difference costs at most two in recurrence order. Thus the
[finite digital test](Carry-window-tensors.md) cannot have a rational
dependence of order below $4\,816\,416$ on such a cycle, or below
$4\,816\,414$ for its differences, at the respective cutoffs. This is
a characteristic-zero consequence. It gives no comparable rank floor
at an individual prime.

The dependence on $B$ also gives an asymptotic improvement for
hypothetical **integer** cycles. Since the positive states are distinct,
$n\ln2-s\ln3\le(1+\ln n)/3$. Apply the published two-log bound
used in [the cycle-spread estimate](Cycle-spread.md) to the reduced
fraction. For large $n$ we get $B^{14.3}\gg n/\log n$.
Here $B$ tends to infinity because the slope tends to an irrational
number. Hence $\log B\gg\log n$. If any $u_i\ge(\log n)^6$ we are done.
Otherwise there are $\gg\log n/\log\log n$ selected primes, since each
prime power is at most $2(\log n)^6$ and only bounded small powers were
omitted. From a set of $l$ such primes at least half have
$u_i\gg l\log l$ by Chebyshev's upper bound on the prime-counting
function. All $\binom{\lfloor l/2\rfloor}3$ triples on such a half are covered. Equation (3) gives

$$
                     r\gg\frac{(\log n)^6}{(\log\log n)^3}.
$$

The tensor and layer estimates give necessary conditions on cycles.
To exclude cycles one still needs an incompatible upper bound or
another obstruction from integral closure. The computations enumerate
denominators of a slope and do not simulate any hypothetical cycle.
