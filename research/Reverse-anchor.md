# Recovering a cycle minimum from a partial inverse word

For the shortened Collatz map, let $m$ be the minimum of a nontrivial primitive positive integer cycle of length $n$ with $s$ odd steps. The map takes odd $x$ to $(3x+1)/2$ and even $x$ to $x/2$. Each state is a unit modulo 3, since the first odd step gives a unit and subsequent steps preserve this property. Also $m>1$ and $m\equiv3\bmod4$. An even minimum immediately decreases and a minimum congruent to 1 modulo 4 drops below itself in two steps.

## The local test

Prescribe a word $V$ of length $d$ entering $m$, containing $r$ ones, and a word $U$ of length $f\ge2$ leaving $m$, beginning with 11. Require $d+f<n$. Both words are written in **forward** order. For a word $W$ write $A_W=3^{|W|_1}$, $B_W=2^{|W|}$, $D_W=B_W-A_W$. Its carry $C_W$ starts at zero and updates by $C\gets3^b C+b2^i$ at zero-based bit $b$ in position $i$. The affine equation is $B_W y=A_W x+C_W$.

Given an integer cap $H$ on $m$, start with $3\le m\le H$ and impose the following strict bounds.

* For every nonempty suffix $T$ of $V$ require $D_T>0$ and $m>C_T/D_T$.
* For every nonempty prefix $T$ of $U$ with $D_T>0$ require $m<C_T/D_T$.

These are exactly the comparisons with the minimum, by the inverse or forward affine equation. Denote the remaining inclusive integer interval by $[L,H']$. Impose
$$
 m\equiv B_V^{-1}C_V\pmod{3^r},\qquad
 m\equiv -A_U^{-1}C_U\pmod{2^f},\qquad
 m\not\equiv B_V^{-1}C_V\pmod{3^{r+1}}. \tag{1}
$$

The two equalities ensure integrality. Indeed the first gives an integer ancestor $(B_Vm-C_V)/A_V$ and the second an integer endpoint. The cleared affine identity for each word forces its first bit by reduction modulo 2. Remove that bit and repeat to prove the entire parity path. The last condition is exactly the requirement that the starting ancestor be a unit modulo 3. Thus the bounds and (1) are sufficient for this local path, including all unit conditions and all comparisons with $m$. They do not enforce distinctness elsewhere or the existence of a completion.

The equalities give one progression of step $J=2^f3^r$ by the Chinese remainder theorem. Exactly one of every three consecutive indices is forbidden by the last condition. In particular, if $H'-L<J$, **at most one target is possible**. Each survivor has only one forward trajectory. A drop below $m$ anywhere excludes it.

## A test at the 38-digit clock

Take $n=58747876685935641174643852319853461199$ and $s=37065783360303743706198517700062797662$. Put $\lambda=n\ln2-s\ln3$. For $m\ge2^{40}$, [the phase and reciprocal estimate, §3, (6)](Phase-reciprocal-budget.md) gives $m\lambda/n<0.15176$. With $8653\cdot10^{-42}<\lambda<8654\cdot10^{-42}$ we get
$$
 m < \frac{0.15176\,n}{8653\cdot 10^{-42}} < 4\cdot3^{156}.
$$
The bound also covers $m<2^{40}$. Consequently **any known incoming word with 156 odd steps determines at most one possible minimum**, using only $U=11$. This holds regardless of the intervening even steps.

The [exact script](../experiments/reverse_anchor.py) takes $V$ with reverse bits $\lfloor(j+1)r/d\rfloor-\lfloor jr/d\rfloor$ for $0\le j<d$. Here the scan uses all $m$ from 3 up to the cap, without using the stronger suffix lower bounds. It checks first drops by exact integer iteration.

| $d$ | $r$ | Before forbidden lift | Forbidden | Dropped | Latest first drop |
|---:|---:|---:|---:|---:|---:|
| 252 | 156 | 1 | 1 | 0 | — |
| 248 | 156 | 1 | 0 | 1 | 8 |
| 227 | 143 | 1,522,591 | 507,530 | 1,015,061 | 291 |

## One rejection covers many different incoming words

Measure the distances $1\le e_1<\cdots<e_r$ of the preceding odd inputs backwards from $m$. Then
$$
 B_V^{-1}C_V\equiv\sum_{j=1}^r 3^{j-1}2^{-e_j}\pmod{3^{r+1}}.
$$
This follows by expanding the carry. The whole test (1) is unchanged if each $e_j$ is replaced by a congruent distance modulo $p_j=2\cdot3^{r+1-j}$. Indeed $2^{p_j}\equiv1\bmod 3^{r+2-j}$ by Euler's theorem. Since the scans above did not use the suffix lower bounds, they exclude **every** such distance vector, even if the inverse paths have different lengths.

For a lower count, each base example has $e_r=d$. Add $p_i z_i$ zeros to the gap just before reaching odd input $i$ in the reverse reading, where $0\le z_i\le\lfloor(n-s+r-d)/(r p_i)\rfloor$. This increases distance $e_j$ by $\sum_{i\le j}p_i z_i$, divisible by $p_j$. The last distance stays at most $n-s+r$, so the remaining $s-r$ ones fit and a forward prefix 11 is possible. Different choices yield different distance vectors. For the row $(227,143)$ the product
$$
 \prod_{i=1}^r \left(1+\left\lfloor\frac{n-s+r-d}{r p_i}\right\rfloor\right)
$$
exceeds $10^{1257}$. This is a count of excluded specifications with a marked minimum. The chosen congruences constrain a small part of the possible histories. The method does not show a hypothetical cycle must have such a history.

Run the linked script under Python 3.9 or newer with assertions enabled. It compares the local test to direct inverse and forward iteration in 342,900 cases, independently brackets the logarithms and the numerical inputs to the phase estimate, and verifies all three rows and the distance counts. It never constructs $2^n$ for the large clock. These are integer checks of the paper arguments.
