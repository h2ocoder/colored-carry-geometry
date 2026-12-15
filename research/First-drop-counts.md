# First-drop length determines the odd count

**Claim.** Use the ordinary Collatz map, counting $3u+1$ and the following halving separately. Suppose $x>1$ is an integer and $h$ is the first positive time its orbit reaches a value $d<x$. Among the $h$ inputs, including $x$ and excluding $d$, let $s$ be odd. Then
$$
6^s<2^h<6^{s+1},\qquad s=\lfloor h\log_6 2\rfloor.
$$
This proves the common odd count asserted by [Conjecture 1, p. 5 of the 2024 Dropping Sets paper](https://rxiv.org/pdf/2403.0077v2.pdf) for every nonempty dropping set, with an explicit formula. We use the numbered conjecture and the convention of Table 4. There is no assumption that every start has a finite drop.

The proof below combines a uniform estimate above $12{,}582{,}912$ with an [exact integer check](../experiments/first_drop_counts.py) through that threshold. The proof is on paper with a computational component. The separate Lean results cover [orbit sums](Drop-sum-decoder.md).

## 1. The small amount of control needed

Shorten the path by writing 1 for $(3u+1)/2$ at an odd input and 0 for $u/2$ at an even one. No intermediate $3u+1$ can be the first drop. The shortened length is $k=h-s$. The last bit is 0 and $x/2\le d<x$. The $k$ input values are all at least $x$ and distinct, since a repeated input would trap the trajectory before it drops.

Write
$$
\rho=\prod_{u\ \mathrm{odd\ input}}\left(1+\frac1{3u}\right),\quad
C=\ln\rho,\quad
\frac dx=\frac{3^s}{2^k}\rho=\frac{6^s}{2^h}\rho.
$$
Consequently
$$
1<\frac{2^h}{6^s}=\frac{2^k}{3^s}=\rho\,\frac xd\le2\rho.
$$
It suffices to prove $C<\ln 3$. We need this only for large starts because we check the power inequality directly below the threshold.

## 2. Counting odd inputs in a size range

This adapts the finite-path counting method in [Floor-conditioned budget](Floor-conditioned-budget.md). Let $L=3\cdot2^K$ with $K=22$ and assume $x>L$. Pay at most $1/(3L)$ for the first odd input if it exists, using $\ln(1+t)\le t$. The remaining ordered list $U$ of odd inputs consists of distinct integers coprime to 3. Indeed the operation $3u+1$ leaves a nonmultiple of 3 and halving preserves this property.

Set $X_r=3\cdot2^{r+1}$ and $A_r=\#\{u\in U:u\le X_r\}$, so $A_{K-1}=0$. For each $r\ge K$ let
$$
j=\lfloor63r/100\rfloor,\qquad B_r=\sum_{i=j}^r\binom ri,\qquad c=3+1/L .
$$
The exact check $(3L+1)^{63}<2^{100}L^{63}$ gives $c^j<2^r$.

For this scale put aside up to the last $r+1$ entries of the whole list $U$. For each other $u\le X_r$, let $v$ be the odd input $j$ positions later in $U$ and $E$ the number of shortened steps from $u$ to $v$. There are exactly $j$ odd operations before reaching $v$ from $u$.

* If $E\ge r+1$, then $v\le u c^j/2^E<u/2\le X_{r-1}$. The map to $v$ is injective because it shifts indices in a list of distinct values by the same fixed $j$. There are at most $A_{r-1}$ such inputs.
* If $E\le r$, at least $j$ of positions $1,\ldots,r$ after $u$ are odd, counting $v$. The initial bit at position 0 is already 1. Thus there are at most $B_r$ possible parity words of length $r+1$. Each word picks a single residue modulo $2^{r+1}$. To see this, two lifts of a length-$i$ prefix differ by $2^i$ and their $i$th outputs differ by the odd number $3^{s_i}$, where $s_i$ counts the ones in the prefix. The next bit selects one lift. In $[1,X_r]$ each residue has three representatives and exactly two are coprime to 3. This case contributes at most $2 B_r$ inputs.

Combining the counts gives
$$
A_r-A_{r-1}\le 2B_r+r+1.
$$
The injection counts starts in the entire lower interval up to $X_r$. Subtraction then bounds the shell $(X_{r-1},X_r]$. No assumption about the order in which shells are visited is needed.

## 3. Bounding the logarithmic correction

Each odd input in that shell contributes at most $1/(9\cdot 2^r)$. Summing the boundary terms $(r+1)/(9\cdot2^r)$ gives $(K+2)/(9\cdot2^{K-1})$. For the binomial tail, weight the summands by $(5/3)^{i-j}\ge1$. This gives
$$
\frac{B_r}{2^r}\le(4/3)^r(5/3)^{-j}\le(5/3)(29/30)^r
$$
using $(4/3)^{100}<(5/3)^{63}(29/30)^{100}$. Thus, with $N=256$ and $a=29/30$,
$$
C\le \frac1{3L}+\frac{K+2}{9\cdot2^{K-1}}+
\sum_{r=K}^{N-1}\frac{2B_r}{9\cdot2^r}+
\frac{10}{27}\frac{a^N}{1-a}.
$$
The exact rational right side is less than $1.096843214<1.097<\ln 3$. The last inequality uses the first six positive terms of $2\sum_{i\ge0}(1/2)^{2i+1}/(2i+1)$, obtained by integrating the geometric series. This completes the large-start proof for arbitrarily long finite paths.

## 4. Finite certificate

Run Python 3 with assertions enabled on [first_drop_counts.py](../experiments/first_drop_counts.py). For every $2\le x\le 3\cdot2^{22}$, start at $y=x$, track $k,s$ under the shortened map until $y<x$, and require $3^s<2^k<6\cdot3^s$. Arithmetic uses unbounded integers, without logarithmic rounding, a time cutoff or an assumption about larger starts. The completed check covers 12,582,911 starts, 141 distinct $(k,s)$ pairs and a maximum shortened length of 246, first reached at 8,088,063. [Recorded output](../experiments/drop_results.txt).

## 5. Context and a separate refinement

[Nikzad, Frinkle and Bagherzadeh, preprint v1](https://hexagonmath.org/pdf/2611.00033v1), Proposition 2.6 and Theorem 2.22, state the stronger finite-path residue estimate $\rho<4/3$ for distinct shortcut inputs above 1. Their estimate would give $2^k/3^s<8/3$ immediately. The proof in §§1–4 is independent of that preprint's verification. We make no priority claim.

There is also a count for **shortened** length, $s=\lfloor k\log_3 2\rfloor$. Here is a route that uses an external finite check. At $K=60$ the same rational bound is below $0.23<\ln(3/2)$, so $2^k/3^s<3$ for $x>3\cdot2^{60}$. The log comparison follows from the same series with $1/5$ in place of $1/2$. For smaller starts, [Rozier and Terracol, Corollary 5.4](https://arxiv.org/pdf/2502.00948) verify coincidence of first drop and first coefficient contraction through $2.8\cdot10^{19}$. Hence $3^s/2^{k-1}\ge1$ immediately before the last halving, giving $2^k/3^s\le2$ there. This stronger count is optional and plays no role in the decoder.

Neither count proves occurrence of a first drop, nor that every first coefficient contraction is a drop. To force even the expected endpoint length $k=1+\lfloor s\log_2 3\rfloor$ one would want $2^k/3^s\le2$, and earlier prefix contractions are a further issue. See [factorization and primitivity](Drop-factor-counts.md).
