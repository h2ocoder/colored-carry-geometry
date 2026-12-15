# How far can a partial prime test go?

This construction gives primitive rational cycles that pass any prescribed finite family of prime-power tests away from 2 and 3. Their full passing divisor has almost as many bits as the required modulus. The periods approach the critical odd-step density, the rational minimum tends to infinity, and short parity words distinguish all starts. Even an interval test that uses every prime at once can be inconclusive.

The assertions below are paper arguments. The family is asymptotic. It does not exhibit a nontrivial positive integer cycle or address nonperiodic escape.

## Statement and conventions

Fix any finite list of prime powers $p^e$ with $p\ge5$. For a binary word $w$ of length $n$ with $s$ ones, let $D=2^n-3^s>0$ and $\lambda=\log(2^n/3^s)$, with natural log unless a base is indicated. Use the shortened map and carry
$$
 C(w)=\sum_{j:w_j=1}2^j3^{s-1-S_j},\qquad S_j=\sum_{i<j}w_i.
$$
The rational start is $x_0=C(w)/D$ and the return obeys $2x_{i+1}=3^{w_i}x_i+w_i$. Set $d=\gcd(C(w),D)$ and $Q=D/d$. Each cyclic rotation has this same reduced denominator, since $2C(w')=3^{w_0}C(w)+Dw_0$ for a one-step rotation and $D$ is coprime to six. The integer numerators $Qx_i$ follow the prescribed parity bits by reduction modulo two. A primitive word forces all its rational states to be distinct, since equal numerators would force identical future bits. A modular return at a divisor of $D$ is equivalent to divisibility of $C(w)$ by that divisor.

There are infinitely many such primitive words with these properties simultaneously. Constants may depend on the fixed list.

* Every listed $p^e$ divides $D$, and the **entire** $p$-part of $D$ divides $d$.
* $\lambda=\Theta(n^{-249/251})$, $\log_2 Q=\Theta(n^{501/502})$, and $\log_2 d=n-\Theta(n^{501/502})$. In particular $Q>1$ and $d/D=1/Q$ tends to zero despite the ratio of bit lengths tending to one.
* Uniformly at all positions, $x_i=\Theta(n^{500/251})$. All cyclic factors of a length $L<1.9\log_2 n$ are distinct. The length is specified below.
* For any collection of copies of **one** repeated factor of length at least two, the fixed-position suffix interval assignment in [Valley-price.md](Valley-price.md) succeeds even at modulus $D$. The assignment need not be realizable by a single completion. Length one is excluded because marking all occurrences of a single bit fixes every bit once the total count is known.

## Choosing the lengths

Let $T$ be a fixed positive multiple of every $\varphi(p^e)$ in the list. Put $\alpha=\log_3 2$. Choose arbitrarily large $K=Tj+2$ and $S=Tb+1$ with
$$
 \delta=K\log 2-S\log 3=\Theta(1/K)>0 .
$$
Here is an elementary justification. Irrationality of $\alpha$ follows from unique factorization. There are coprime $a,q$ with $q$ arbitrarily large and $|\alpha-a/q|<1/q^2$. Indeed, pigeonhole the $N+1$ fractional parts of $i\alpha$ for $0\le i\le N$ in $N$ equal intervals and reduce the resulting fraction. The errors tend to zero so the reduced denominators are unbounded. For $q\le j<2q$, the fractions $ja/q+(2\alpha-1)/T$ modulo one form a translated $1/q$ grid. Choose a point in $[3/q,4/q]$. Replacing $a/q$ by $\alpha$ changes it by less than $2/q$. Hence $j\alpha+(2\alpha-1)/T-b$ lies in $(1/q,6/q)$ for some integer $b$. Multiplication by $T\log 3$ proves the desired estimate.

Define
$$
 u=\lfloor K^{1/500}\rfloor,\quad h_1=Tu,\quad h_2=T(u+1),\quad
 r=\operatorname{lcm}(2h_1,2h_2)=2Tu(u+1).
$$
There are $r$ consecutive blocks, indexed by $j$ modulo $r$, each with $K$ bits and $S$ ones. Write $B=2^K$, $A=3^S$. Then
$$
 n=rK,\qquad s=rS,\qquad D=B^r-A^r,\qquad \lambda=r\delta .
$$
In particular $n=\Theta(K^{251/250})$, $\lambda=\Theta(K^{-249/250})$, and $\log_2 D=n-O(\log K)$ from $D=2^n(1-e^{-\lambda})$.

## Encoding the location of each bit

The following explicit encoding keeps the weights fixed while separating positions. Use
$$
 \ell=\lceil(\log_2 K)/148\rceil,\qquad L=257(\ell+3)+303 .
$$
For sufficiently large $K$, $L<1.9\log_2 K$ since $257/148<1.9$. Let $m$ be the largest multiple of $\ell$ with $256m+303\le K$. There are $m$ cells in a block. Their ordinary lengths are 256 or 257. Take exactly $K-303-256m$ of the longer lengths, for example at the end. This count is below $256\ell$ and hence below $m$ for large $K$. Extend the first cell by another 303 bits. All blocks have the same cell boundaries. At each boundary $t$ within a block prescribe exactly $\lfloor tS/K\rfloor$ ones in the preceding $t$ bits. Consecutive differences give the cell weights.

1. An ordinary cell starts with 15 zeros and a one. Next are two variable pairs, each either 01 or 10. They are followed by fifteen groups of fifteen bits each. Each group starts with one and has total weight 9 or 10. End with 11 or 12 bits consisting of 010 followed by ones.
2. The first cell has 127 initial zeros instead of 15. Its final 11 or 12 bits start with one variable pair 01 or 10 followed by ones. Append 191 more ones. Thus the additional length is $112+191=303$.
3. An ordinary cell can have every weight 147 through 162 at length 256, or 148 through 163 at length 257. The special cell can have 339 through 354 or 340 through 355 at lengths 559 and 560. These ranges include the rounded differences, which are 161 or 162, 162 or 163, 352 or 353, and 353 or 354 respectively for large $K$. The bounds use $0.6309<\alpha<0.6310$, checkable by $3^{6309}<2^{10000}<3^{6310}$. Choose the necessary groups of weight 10 first and the rest of weight 9. In each group the trailing fourteen positions have $\binom{14}{8}=3003$ or $\binom{14}{9}=2002$ choices. Encode ten bits by the first 1024 choices in lexicographic order for its weight. Decoding uses the observed weight. This gives 150 payload bits per cell.

Divide the cells into groups of $\ell$ consecutive cells, numbered $b=0,\ldots,m/\ell-1$. In each cell use two payload bits as flags for the first cell of a group and membership in the last group of the block. The remaining 148 bits give one base-$2^{148}$ digit of $b$, least significant digit first, padded to $\ell$ digits. There is enough space because $2^{148\ell}\ge K$.

Any $\ell$ consecutive payloads recover the starting cell index modulo $m$. The first-cell flag gives the starting offset $a$ within the group. The digits read are the high $\ell-a$ digits of $b$ and the low $a$ digits of the next group. If the starting group is the last, its flag identifies it. Otherwise subtract one modulo $2^{148a}$ from the low digits of the next group to recover the missing digits. At $a=0$ all digits are read directly.

For each $h=h_1,h_2$, encode $j\bmod h$ in $\lceil\log_2 h\rceil$ binary digits preceded by a zero. Complement this whole string if $j\bmod 2h\ge h$. In the corresponding variable pair after the cell header, place the bit of this string indexed by the cell number modulo the string length, with 01 and 10 representing the two choices. The string length is at most $\lceil\ell/2\rceil$ for large $K$ since $1/500<1/296$. Among $\ell$ consecutive cells there are at least $\lceil\ell/2\rceil$ in a single block. Once the cell indices are known, this portion gives both complete strings in known phase, hence the block number modulo $2h_1$ and $2h_2$. These determine it modulo $r$. If the portion is from the next block, decrement its number.

The only appearances of fifteen zeros followed by one are the ends of the headers. Indeed each payload group starts with one and has at most six zeros. The longer header has just one such ending. A window of $L$ bits always contains one such trigger followed by the payloads of $\ell$ consecutive cells. The distance allowance includes a partial cell, $\ell$ cells and marker slack, with at most one exceptional extension of 303 bits because $m>\ell+3$. Read from the first complete trigger. Its offset and the recovered cell and block index give the starting bit position modulo $n$. This proves the claimed distinctness and primitivity independently of the auxiliary pair in the first cell's tail.

## What the prime tests see

For the auxiliary pair in the first cell's tail, start with 10 when $0\le j\bmod 2h_1<h_1$ and 01 otherwise. Form a second candidate by flipping its orientation just at $j\equiv0,h_1\pmod{2h_1}$. Both choices reverse orientation after a shift by $h_1$.

The carry $c_j$ of block $j$ depends additively on the variable pairs. Each pair has a fixed odd count, so in the carry formula every term outside it is unchanged by a swap. The carry gap for replacing 10 by 01 at position $p$ with $v$ ones after the pair is $2^p3^v$. Centering each contribution at its midpoint gives
$$
 2c_j=c_*+f_1(j)+f_2(j),\qquad f_i(j+h_i)=-f_i(j)
$$
with integer $c_*$ and integer-valued $f_i$. The auxiliary pair contributes to $f_1$.

At the block boundaries the recurrence is $B y_{j+1}=A y_j+c_j$. Each forcing has a unique periodic solution because $A/B<1$. The constant input $c_*$ contributes $c_* /(B-A)$ to $2y_0$. The solution driven by $f_i$ changes sign after $h_i$ blocks by uniqueness. Iterating $h_i$ steps therefore gives a denominator dividing $B^{h_i}+A^{h_i}$. Consequently, for either candidate,
$$
 Q\mid 2(B-A)(B^{h_1}+A^{h_1})(B^{h_2}+A^{h_2}).
$$
At each specified $p^e$, Euler's theorem gives $B\equiv4$, $A\equiv3$ and $B^{h_i}\equiv A^{h_i}\equiv1$ modulo $p^e$. Thus $p^e\mid D$ but $p\nmid Q$. This proves passage of the full prime powers, including any additional exponents in $D$.

The two starts differ, up to sign, by
$$
 \frac{2^p3^v A^{h_1-1}}{B^{h_1}+A^{h_1}},
$$
where $p,v$ refer to the auxiliary pair. Indeed the difference in forcing is a single nonzero carry gap at the first step of the first $h_1$ blocks and its negative on the next half. The denominator shown is coprime to six, so it survives in full. It divides the least common multiple of the two reduced denominators. Choose the candidate with larger denominator. For this candidate
$$
 \tfrac12 Kh_1 \le \log_2 Q\le 3+K(1+h_1+h_2).
$$
This proves nonintegrality and the asserted order of growth of $\log_2 Q$ and $\log_2 d$. The argument uses no estimates of prime density.

## Heights and repeated factors

At any starting position, for any prefix of length $i\le n$, let $M_i=3^{S_i}/2^i$ in that rotation. At a cell boundary the cumulative count differs from length times $S/K$ by less than one. Inside a cell the discrepancy is bounded by 561. Taking differences gives a uniform bound for rotated prefixes. Therefore $|\log M_i|=O(1)$, since $i\delta/K\le\lambda=o(1)$. The rational state at that start satisfies
$$
 x=\frac{\sum_{i:w_i=1}1/(3M_i)}{e^\lambda-1}=\Theta(n/\lambda)=\Theta(K^2).
$$
This follows by dividing the cleared return identity by $3^s$. The estimates are uniform over all starts.

Write $M=\min_i x_i$. If a length-$k$ factor has $b$ ones and $a\ge2$ copies then $k<L$. Distinct length-$L$ factors give $a\le 2^{L-k}$ by counting extensions. Also $3^b=O(2^k)$ by the prefix bound. Thus
$$
 a\max(2^k,3^b)=O(2^L)=o(M).
$$
In particular, height bounds alone that require room for $a$ distinct values at the start or end cannot exclude these words. Actual congruence of differences on the integer lattice is a stronger requirement.

## Why the matching test is inconclusive

Take any selected occurrences of one repeated factor of length $2\le k<L$. Mark the union of their positions. Even if all occurrences are selected, **every block has an unmarked zero and an unmarked one**.

* If $k\le64$, a mixed factor cannot cover the middle of the 127-zero run or the middle of the long terminal run of ones in the first cell. A pure factor cannot cover the isolated bit of that type in an ordinary tail 010 followed by ones. It also misses all bits of the opposite type.
* If $k>64$, either the two central positions remain free in every block or the factor contains a pure run of length at least 33 by looking toward the longer side of a covered center. Ordinary portions cannot contain such a run. Their group boundaries, leading ones, headers and tails limit runs to fewer than 32. Thus every occurrence of that factor is within $L$ positions of a special cell, leaving ordinary cells far from such cells completely free since $L=o(K)$.

In particular the shape cost from [Valley-price.md](Valley-price.md) cannot exclude these words at $Q=1$ using a valid upper bound on $M$. Indeed its exponent $n-s-(k-b)-P(C_i)$ is at least one because at least one zero is free and $P(C_i)\le\#_0(C_i)$. The largest extra charge $(a-1)3^b$ is $o(M)$. For a single-bit factor the same shape comparison holds, since the covered complement consists of one repeated symbol and has cost zero.

For the fixed-position interval test, take the suffix $U$ after any selected copy, of length $n-k$. It contains at least $r-2$ whole blocks. Choose $z=\lfloor(r-2)/3\rfloor$ free ones, one per early complete block, and $z$ free zeros, one per late complete block. Change the former ones to zeros and the latter zeros to ones. This respects the counts and every fixed position in the suffix. There is an unchanged middle one between the two sets.

Each original term of the carry of $U$ is $3^{s-b}/(3M_i)$ for the prefix multiplier in the rotation starting at $U$, so it is $\Theta(2^{n-k})$. The whole original carry is $O(n2^{n-k})$. In the modified suffix the middle term increases by a factor $3^z$ because that many extra ones now follow it. All other terms are nonnegative. Therefore the interval of possible carries has span at least
$$
 (c\,3^z-Cn)\,2^{n-k}> nD
$$
for some fixed positive constants $c,C$ and all sufficiently large $K$. Here $z=\Theta(K^{1/250})$, $k=O(\log K)$ and $D<2^n$. The two displayed witnesses are legal completions for the interval computation, which leaves unmarked positions free and does not prohibit extra copies.

Every such interval contains at least $n$ values of **any** specified residue modulo $D$. Since there are at most $n$ intervals, distinct representatives exist by choosing them one at a time. This proves the assertion even for the common residue forced by the prefix. It does not imply that those representatives are actual carries, nor that they come from one word. This distinction remains essential to using a simultaneous prime test.

## Finite construction checks

Run [near_prime.py](../experiments/near_prime.py) with Python 3.10 or newer and assertions enabled. The scaled tests use $T=4$, $K=6462$, $S=4077$, $u=1$ and **enlarge** $\ell$ to 8 so both channel tags can be read at this finite size. One run uses the stated counter radix, and another reduces it to two to test carries across digits. For each radix the program builds both pulse choices, decodes the cell and block addresses and independently counts 103,392 distinct cyclic windows of length 3,130 in each word. It verifies the exact carry sum, denominator divisibility, full 5-part passage and the pulse gap with its 25,849-bit reduced denominator. Both reduced cycle denominators have 84,000 bits in each run. These are tests of the encoding and arithmetic identities. The asymptotic length, height and interval-span estimates are proved above and are not asserted at this small scale.
