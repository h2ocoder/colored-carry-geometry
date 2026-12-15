# Counting the same parity word at all prime powers

For a length $n$ and $s>0$ ones put $D=2^n-3^s>0$. Count words with a marked start, so rotating a primitive word produces $n$ words. Let $C$ be the carry of the shortened map, obtained at bit $a_i$ by updating $C\gets3^{a_i}C+a_i2^i$ starting from zero. For each $m\mid D$ define
$$
 N_m(n,s)=\#\{w:|w|=n,\ |w|_1=s,\ m\mid C(w)\}.
$$
The [closure equivalence](../lean/ColoredCarry/ResonantClosure.lean) makes $N_D$ an exact count for integer returns. A prime-power test is necessary. The same word must belong to every one of those sets. Individual cardinalities cannot determine their intersection.

## Split the carry into two lists

For $n=2h$ split $w=PR$ into halves with $k$ and $s-k$ ones. The congruence is
$$
 3^{s-k} C(P) \equiv -2^h C(R)\pmod m .
$$
Sort both residue lists separately for every feasible $k$ and add products of multiplicities for equal values. Every word is counted once. The sort takes $O(n2^{n/2})$ elementary machine-word operations per modulus within the supported range, after finding divisors, and the storage is $O(2^{n/2})$. This remains exponential. Downward subtraction over the divisors gives the exact count $E_m$ with $\gcd(C,D)=m$ via $N_m=\sum_{m\mid t\mid D}E_t$. The reduced denominator at this entry is $Q=D/m$.

## Two benchmarks

| $n,s$ | All words | $D$ | $N_D$ | Minimum $Q$ | Words attaining it |
|---|---:|---:|---:|---:|---:|
| 38,16 | 22,239,974,430 | 274,834,860,223 | 0 | 77 | 38 |
| 46,29 | 1,749,695,026,860 | 1,738,366,812,781 | 0 | 39,409 | 40,204 |

At $(38,16)$ the full factorization is $7\cdot11\cdot48259\cdot73961$. There are no closures at $D/7$ or $D/11$. At $D/77$ all 38 hits are rotations of the primitive word **10001011001011010110111010001100000000**. Its carry is $D/77$ and its rational start is $1/77$. The [pooled walk example](Pooled-lifts.md) checks its primitivity and the failure of branching to detect the missing factor.

At $(46,29)$ exactly 44,390,598 words pass modulo 39,409 and 40,204 pass modulo 44,110,909. These two primes multiply to $D$. No word passes both. These small benchmark clocks test the methods and do not establish a new verification range.

## A target for analysis at variable length

Put $T(n,s)=N_{2^n-3^s}(n,s)$. For the primitive count use
$$
 P(n,s)=\sum_{d\mid\gcd(n,s)}\mu(d)T(n/d,s/d).
$$
Indeed, repeating a word leaves the rational fixed point unchanged by summing the geometric series in its affine map. Thus integrality is inherited in both directions and Möbius inversion removes precisely the proper powers. The primitive count is a nonnegative multiple of $n$. A uniform bound $P(n,s)<n$ for all $n>2$ would therefore rule out all nontrivial positive cycles. The shortened cycle $1,2$ remains. This is a target, with no such general estimate established here.

Two ways of expressing the needed cancellation are
$$
 T(n,s)=\frac{1}{D}\sum_{t=0}^{D-1}\sum_{|w|=n,\ |w|_1=s} e^{2\pi i t C(w)/D}
 =\frac1D[z^s]\operatorname{tr}\big((P_0+z P_1)^n\big).
$$
Here $P_a$ is the permutation matrix for $x\mapsto(3^a x+a)/2$ on residues modulo $D$, acting on row states. The first identity is additive character orthogonality. For the second, every selected word acts by a translation, with trace $D$ at closure and zero otherwise. For $D=1$ use the one-point action. Tensoring these actions over the prime powers with the **same** bit in each factor preserves the joint test. Taking independent sums over bits at each prime loses it. The trace formula by itself offers no saving when the dimension is exponential.

## Reproduction

Compile [clock_join.cpp](../experiments/clock_join.cpp) with GCC or Clang supporting unsigned 128-bit integers. From the experiments directory run

~~~sh
g++ -O3 -std=c++17 clock_join.cpp -o clock_join
./clock_join | diff -u clock_join_results.txt -
~~~

The program first compares against direct scans for every even $2\le n\le14$ with positive $s,D$, at every divisor of $D$. Assertions must be enabled. The two default cases reproduce the [full tables](../experiments/clock_join_results.txt). Optional arguments are an even length through 46 and a positive odd-step count through 29 with $D>0$. The [rational control](../experiments/pooled_lifts.py) independently tests the 38-bit witness. The code and tables are finite checks, separate from the formal closure equivalence.
