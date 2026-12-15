# A two-sided denominator test on Collatz words

15 December 2026 · [Earlier switch family](Cycle-local-rank.md) ·
[Exact checker](../experiments/mixed_cycle_sieve.py) · [Results](../experiments/mixed_cycle_sieve_results.json)

Let $s=181$, $N=287$. Give a marked word of positive odd-step
exponents $e_0,\ldots,e_{s-1}$ cumulative sums $A_0=0$,
$A_{i+1}=A_i+e_i$, $A_s=N$. Allow every such word satisfying

$$
|A_i-\lfloor iN/s\rfloor|\le1.
$$

This includes every one of the previous $2^{75}$ switched words,
since a disjoint swap raises one cumulative sum by one. There are
exactly 5,876,196,495,536,931,196,247,299,316,687,269,927,547,362,508,705,509,213,515,273
marked words in the wider family. **Each rational cycle in this
family has a reduced denominator with a prime factor at least
30,567,337.** This finite claim concerns a specific family, without
any claim of improving general period records.

## Proof by a reproducible finite calculation

Write $D=2^N-3^s$ and $C=\sum_{i<s}3^{s-1-i}2^{A_i}$. The starting
value is $x=C/D=u/q$ in lowest terms. All rotations have this same
denominator as $D$ is coprime to 6 and the recurrence is
$2^{e_i}x_{i+1}=3x_i+1$. Exact division gives $5^2\parallel D$.
The checker divides $D/25$ by every odd integer from 3 up to but
excluding 30,567,337 and finds no divisor. The endpoint divides it.
It remains to exclude $q=1,5,25$.

For each $q$, bound $u$ by rounding the extremes of $qC/D$ inward.
The smallest and largest feasible $A_i$ are obtained by intersecting
the strip with $[i,N-s+i]$ and fixing both endpoints. Each pointwise
extremal sequence increases strictly. For each numerator in range
test the single equation $uD=qC$ separately modulo $2^a$ and $3^b$.
Only the beginning matters modulo $2^a$, since all terms with
$A_i\ge a$ vanish. Only the last $b$ terms matter modulo $3^b$.
It is safe to allow different words in the two tests. An actual
solution would pass both with the same numerator.

|$q$|Integer range for $u$|$a$|$b$|Pass binary|Pass ternary|Pass both|
|---:|---:|---:|---:|---:|---:|---:|
|1|262–1,028|14|9|31|48|0|
|5|1,307–5,144|16|14|112|58|0|
|25|6,534–25,724|32|13|23|319|0|

The test includes unreduced candidates. In every row decreasing either
precision by one while holding the other fixed leaves candidates.
For $q=1$ one fewer binary digit leaves 623 and 967, while one fewer
ternary digit leaves 263 and 823. These are survivors of partial tests.

The checker evaluates the affine sum and independently runs the
integer numerator recurrence forward and backward at each precision.
It counts words by keeping the latest cumulative exponent and the
partial sum modulo 25. Each transition to a higher admissible exponent
$j$ updates the partial sum to $3C_{\rm partial}+2^j$ except at the
terminal endpoint. About 4% of words already cancel all of 25, so
that single cancellation test cannot exclude the family.

For the original 75 switches alone the integer range is $[517,688]$.
Modulo 64 ten starts remain and modulo 27 thirteen remain. The joint
residues modulo 1728 are $265,427,697,955,1225,1387,1657,1723$,
outside the interval. The earlier ten-bit test also works there.

## A bound across periods

Now take $\alpha=\log_2 3$, $N=\lceil s\alpha\rceil$ and impose the
same strip for arbitrary large $s$ of least odd period $s$. Write
$M=\max_i x_i$ and $\Delta=N\log 2-s\log 3$. Then

$$
qM\gg (s/\log s)^{7/5},\qquad
q\gg \frac{\Delta s^{2/5}}{(\log s)^{7/5}}.
$$

To see this, put $d_i=\lfloor(i+1)N/s\rfloor-\lfloor iN/s\rfloor$
and $t_i=A_i-\lfloor iN/s\rfloor\in\{-1,0,1\}$, extending periodically.
An allowed transition has $t_{i+1}\ge t_i+1-d_i$. Any length-$h$
block of the floor increments has at most $h+1$ possible patterns,
by the breakpoints of the starting fractional part.

For length 96 and all sufficiently large $s$, the floor patterns are
among those for slope $\alpha$. Indeed the phase breakpoints are
$-jN/s\bmod 1$ for $0\le j\le96$. At such a breakpoint the increments
are differences of consecutive floors of $(i-j)N/s$. All these floors
stabilize to those for $\alpha$ by irrationality, including the constant
zero at $i=j$. The left endpoints give all patterns by right continuity.
The checker evaluates these 97 patterns with exact bit lengths of
powers of 3. Starting with one continuation per final state and summing
backward over allowed transitions gives a maximum of
$B=469371470147482585078203726195675$ continuations per initial state.
It checks $B^7<3^{5\cdot96}$.

Partitioning into blocks of 96 and a bounded remainder therefore gives
$L_h\ll(h+1)3^{5h/7}$ distinct length-$h$ exponent patterns. On equal
patterns of exponent sum $A$, the difference of two starting numerators
is divisible by $2^A$ by subtracting the affine recurrences. Here
$A\ge hN/s-3$. Taking $h=\lceil\log_3(qM)\rceil$ gives
$2^A\ge qM/8$, so at most nine distinct numerators share a pattern.
Hence $s\ll(1+\log(qM))(qM)^{5/7}$, giving the first claim by splitting
off $qM>s^2$. Finally, in every rotation the partial sums deviate from
$iN/s$ by at most 3. Thus $C\ll s3^s$ since $\Delta\le\log 2$,
and $M\ll s/\Delta$, proving the second claim.

In particular an integer cycle in this strip would require
$\Delta\ll (\log s)^{7/5}/s^{2/5}$. Very close rational approximations
to $\alpha$ can meet that condition. Unrestricted cycles can leave
the strip. Neither gap is closed by these calculations.
