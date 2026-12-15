# A shape cost for repeated parts of a primitive cycle

This paper argument combines the common parity gap with the position of the minimum. It applies to arbitrary cyclic occurrences, including overlaps. The [Lean source](../lean/ColoredCarry/PrefixGap.lean) treats the endpoint gap and interval corollary for $Q=1$. The shape inequality and interval matching argument below are separate paper results.

Let $x_0,\ldots,x_{n-1}$ be the distinct positive integer numerators of a periodic trajectory with common reduced positive odd denominator $Q$, written cyclically. The step rule is $2x_{i+1}=3^{a_i}x_i+Qa_i$, $a_i=x_i\bmod 2$. Write $M=\min_i x_i$, $s=\sum_i a_i$, $\tau=\log_2 3$ and $g=\tau-1$. The period equation gives $D=2^n-3^s>0$ and $Q\mid D$.

Write $\#_a(C)$ for the number of copies of the bit $a$ in a string $C$, and $S_j(C)$ for the number of ones among the first $j$ bits. Define
$$
 P(C)=\min_{C=IJ}\{g\,\#_1(I)+\#_0(J)\}
      =\#_0(C)-\max_{0\le j\le |C|}(j-\tau S_j(C)).
$$
The split may be at either endpoint. For a string of zeros followed by ones, $P=0$. For more general strings, each one before the split and each zero after it contributes a cost. All tests involving $2^{P(C)}$ can use exact rationals, since each split gives $3^{\#_1(I)}2^{\#_0(J)-\#_1(I)}$.

## The finite inequality

Take $m\ge2$ occurrences of a common length-$\ell$ cyclic factor $R$, $1\le\ell<n$, with $k$ ones and $e=\ell-k$ zeros. Choose any of them at $i$. Remove its $\ell$ positions, traverse the complementary arc from $i+\ell$ back to $i$, and retain precisely the positions covered by at least one other chosen copy. Read them in that order, omitting gaps, to form $C_i$. Count each covered position once. Let $j$ denote the number of chosen copies whose starting numerator is smaller than $x_i$.

Then
$$
 (M+j3^k)\,2^{P(C_i)}\le M\,2^{n-s-e}. \tag{1}
$$

To prove this, the common affine identity gives for any two starts $i,l$ a signed integer $t$ with
$$
 x_{i+r}-x_{l+r}=2^{\ell-r}3^{S_r(R)} t\qquad(0\le r\le\ell).
$$
Indeed divisibility by $2^\ell$ at the start follows by coprimality with $3^k$, and the common prefixes then give the full formula. The copies may overlap. In particular the order of the values at every matching offset is the same as their starting order, and $x_{i+\ell}\ge M+j3^k$.

For $j>0$ the larger copy cannot contain the global minimum, since a smaller copy is strictly smaller at every corresponding position. Split the complementary arc into $I$ from $i+\ell$ to the minimum and $J$ from the minimum back to $i$, in step notation. Positivity of the affine correction yields
$$
 x_{i+\ell}\le M\,2^{\#_0(I)-g\#_1(I)}
 =M\,2^{n-s-e-\#_0(J)-g\#_1(I)} .
$$
The split induces a split of $C_i$. The cost of the full complement is at least the induced cost on the covered positions, which is at least $P(C_i)$. This proves (1). For $j=0$ use $P(C_i)\le\#_0(C_i)\le n-s-e$ directly.

Without knowing the order of the starting values, form capacities
$$
 T_i=\frac{M}{3^k}\left(2^{n-s-e-P(C_i)}-1\right).
$$
Sorting them in increasing order necessarily gives $T_{(j)}\ge j$, $j=0,\ldots,m-1$. Otherwise at least $j+1$ copies would have to occupy only $j$ smaller ranks. For an exclusion test, the correction telescope gives $M\le sQ/(3\delta)$, with $\delta=\ln(2^n/3^s)>D/2^n$. Thus $sQ2^n/(3D)$ is a strict, entirely rational upper bound for $M$.

For disjoint copies $C_i=R^{m-1}$. Splitting within one copy and charging every complete copy on the cheaper side gives exactly
$$
 P(C_i)=P(R)+(m-2)\min(gk,e).
$$
Indeed any split has at least $m-2$ whole copies, and the bound is attained by splitting the first or last copy optimally. The largest rank in (1) gives
$$
 \ell+gk+P(R)+(m-2)\min(gk,e)+\log_2(m-1)<n-s+\log_2 M .
$$
For comparison, the weighted carry bound for the same $m$ starts is
$$
 (m-1)D<Q\,2^{n-s-e}3^{s-k}.
$$
Indeed the remaining suffixes have $s-k$ ones and $n-s-e$ zeros. Each suffix carry lies between zero and $2^{n-s-e}3^{s-k}$, strictly below the upper endpoint, as seen by placing all ones last. Subtracting the rotated period equations for the smallest and largest starts cancels their common prefix contribution and gives $D(x_{\rm large}-x_{\rm small})=Q 2^\ell(C_{\rm large}-C_{\rm small})$, with $C$ denoting a suffix carry. Divide by $2^\ell$ and use the initial spacing. The shape cost can be large for nearly balanced copies, though its right side includes the minimum.

## An exact example

Consider the same total counts as in [Mixed-blocks.md](Mixed-blocks.md), without imposing a decomposition into expanding and contracting blocks. Use $n=58747876685935641174643852319853461199$, $s=37065783360303743706198517700062797662$ and $\ell=\lfloor n/4\rfloor$. The [certificate](../experiments/valleyprice.py) checks $8653\cdot10^{-42}<\delta<8654\cdot10^{-42}$ and $M<2^{250}$ at $Q=1$ by rational series for $\ln(4/3)$ and $\ln(3/2)$.

Two disjoint copies of any such $R$ are impossible when $k\le0.64\ell$ and $\max_j(j-\tau S_j(R))\le\ell/5$. Indeed the left side is at least
$$
 1.8\ell-(2-\tau)k\ge1.53376\ell>n-s+250 .
$$
Meanwhile $\ell+gk\le1.3744\ell<n-s$, which passes the old unpenalized two-copy bound $\ell+gk<n-s+\log_2(3^s/D)$, since $\delta<\ln 2$. For example, take an arbitrary concatenation of `11010` or `10110` truncated at length $\ell$. Any two copies on disjoint arcs would already violate (1), whatever the intervening bits. Each complete five-bit piece has deficit less than $1/4$, with at most four further deficit units for an incomplete piece. The two copies fit the total bit counts.

## Matching the suffix intervals at all prime powers

This test can use only a common factor, its locations and the total counts. Let $H(V)$ denote the carry of a binary string $V$, obtained from zero by updating $h\gets3^{a_t}h+a_t2^t$ at each zero-based index $t$. For the rotation $R U_i$ at each chosen start,
$$
  D x_i = Q\left(3^{s-k}H(R)+2^\ell H(U_i)\right).
$$
Thus all suffix carries are distinct, since the starting numerators are distinct. For any $d\mid D/Q$, they must lie in the **same** residue class
$$
 \rho=-3^{s-k}H(R)2^{-\ell}\pmod d.
$$
In particular test $d=D$ to exclude primitive integral returns, or first test proper divisors.

Let $f,t$ be the numbers of zeros and ones outside the union of all chosen occurrences. Every suffix $U_i$ has the prescribed subsequence $C_i$ and those free bits. Its carry lies between $H(1^t C_i 0^f)$ and $H(0^f C_i 1^t)$. These extrema follow by moving free ones left and free zeros right for the minimum, reversing directions for the maximum. If the positions of the covered bits are retained, tighten the interval by filling the first $t$ free slots with ones for the minimum and the last $t$ for the maximum. This works even with intervening fixed slots. The carry increases with the ordered positions of the ones by its explicit expansion as a sum of powers of two weighted by powers of three.

To assign distinct values from $\rho+d\mathbb Z$, process the closed intervals in order of increasing upper endpoint. Give each the smallest unused eligible value in it. A failure proves impossibility. Indeed, in any feasible assignment of remaining intervals, if the chosen value belongs to a later interval, exchange it with the value assigned to the current interval. The latter value is at least as large and fits below the later upper endpoint. This proves the greedy rule by induction. A successful assignment is only necessary. Some intermediate values may be unattainable, and the completions of all rotations must agree.

**Example.** For $n=8,s=4$, require the initial pattern 0101. The two copies of $R=01$ leave four free bits with two ones. The suffix intervals are $[38,98]$ and $[47,92]$. At $D=175$ the only eligible value in each is $74$. Therefore a primitive integer return is impossible for every completion. The repeated word 01010101 attains that value twice and has period two. Separate interval assignments exist modulo 25 and modulo 7, even though no joint assignment exists. For example $49,74$ work modulo 25 and $67,74$ modulo 7.

**Two larger examples.** For the clocks from [the exact census](Clock-join.md), require the following pairs of copies, with positions indexed from zero. In each row the first gap contains ten free bits. The other gap contains the remaining free bits. All placements with the prescribed total count are allowed.

| $(n,s)$ | $R$ | Starts | Completions | Only eligible value in both intervals |
|---|---|---|---:|---:|
| 46,29 | 111111011111 | 0,22 | 170,544 | 606,462,137,479 |
| 38,16 | 11110 | 0,15 | 3,108,105 | 128,827,761,240 |

For the first row the two fixed-slot intervals are $[557875145,698728457216]$ and $[1137263561,1965850923008]$. The seven remaining ones have $\binom{22}{7}$ possible placements. The second row has eight ones to place in 28 slots. Its intervals are $[577265,211997393920]$ and $[17550065,323355934720]$. In each row both earlier bounds pass using the rational upper limit on $M$. Separate assignments work modulo each maximal prime power of $D$. At the full modulus both intervals force the same value in the last column. Hence none of those completions can be a primitive integer return. For the first row the coprime counts also rule out every proper repetition. These examples test a method of excluding whole classes within already enumerated counts.

## Reproduction

Run [valleyprice.py](../experiments/valleyprice.py) with Python 3.9 or newer and assertions enabled. The check ran through period 13 on 1,131 primitive positive rational cycles, covering 15,428 repeated groups, 9,393 disjoint and 6,035 overlapping. There were 7,034 groups of three or more copies, 47,587 occurrences, 108,643 positionwise difference checks and 11,140 positive penalties on nonminimum ranks. The rational integer-cycle test excluded 1,299 groups, 43 of which passed the earlier multiplicity-only carry test. The subsequence intervals excluded 12,828 groups and retaining the positions excluded 14,244. Of the latter, 3,751 passed both the multiplicity and shape tests, 1,924 had an eligible value in every interval considered separately, and 4,555 passed the interval assignments at every individual prime power with at least two different prime divisors of $D$. These categories may overlap. Separate assignments may use different completions. All counts refer to factor groups, and several groups can belong to one cycle. No result here forces a repeat at the required length.
