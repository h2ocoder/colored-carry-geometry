# Shared targets and an effective bound across disjoint cycles

Use the shortened map $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. Write $F(x)$ for the next odd input from odd $x$, obtained by stripping all powers of two from $3x+1$. These results concern positive integers. Count primitive cycles once up to rotation.

* A sharp eight-step example reduces 11 to 10 when different inverse paths must use the same target.
* A separate counting argument bounds **the sum of the logarithmic gaps of all cycles** whose minimum exceeds $3\cdot 2^{123}$. The sum is below $0.018747$, with no restriction on periods, odd counts or maximum heights.

This continues [inverse layers](Inverse-layers.md), [the phase identity](Phase-reciprocal-budget.md) and the permutation argument in [the two-clock branch](https://github.com/h2ocoder/colored-carry-geometry/blob/562b0301702f4fd063c27ba63ab02a4cadb2b30f/research/Two-clock-cycle-packing.md). See also [paired windows](Paired-windows.md) for earlier asymptotic sparsity results. The numerical bound here uses explicit elementary estimates. There is no claim of priority.

## 1. An incompatibility at a shared ternary digit

Write D for the inverse operation $y\mapsto2y$ and O for $y\mapsto(2y-1)/3$. Cycle states are units modulo three, so O is allowed only at $y\equiv2,8\bmod9$. A proposed nontrivial minimum is $3\bmod4$.

Take $m\equiv23\bmod36$, so $m=5+9t$. Among the first eight reverse steps the first O can occur only at step 3 or 5. This follows by doubling 5 modulo 9. The all-D path contributes one. The other groups start with DDO and DDDDO respectively, giving
$$
 a=(8m-1)/3,\qquad b=(32m-1)/3.
$$
Both depend on **the same** $t\bmod3$.

For a unit residue $c\bmod9$, let $U_0(c)=1$ and begin $U_{h+1}(c)$ with $U_h(2c\bmod9)$. If $c=2,8$ add the maximum of $U_h(v)$ over the three lifts $v\equiv(2c-1)/3\bmod3$ modulo 9. This bounds all unit paths by induction since any particular O selects just one lift. In the two groups there are five and three steps left.

| $t\bmod3$ | $a\bmod9$ | $b\bmod9$ | $U_5(a)$ | $U_3(b)$ | Including all D |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 4 | 8 | 5 | 4 | 10 |
| 1 | 1 | 5 | 6 | 2 | 9 |
| 2 | 7 | 2 | 2 | 4 | 7 |

The separate maxima $6$ and $4$ require incompatible digits. The bound $1+6+4=11$ reduces to **10** for any one target. Both separate maxima occur, for example the first at 95 and the second at 167. Sharing this one digit is equivalent here to retaining one more ternary digit until the first O.

Ten is sharp even when every earlier value must be strictly above the target. For $m=167$ the eight-step ancestors meeting both tests are
$$
175,\ 526,\ 527,\ 1580,\ 1582,\ 4744,\ 4748,\ 14240,\ 14248,\ 42752.
$$
This is local sharpness. In fact $T^{29}(167)=122$, so 167 cannot be a cycle minimum.

## 2. Count different cycles together

The preceding example bounds alternatives before closure. A given actual cycle has only one predecessor in the cycle at each depth. Different primitive cycles are disjoint by determinism. We can exploit this more directly by applying the same forward map to the odd states of **every** cycle in a collection.

For a cycle $C$ with period $n_C$ and $s_C$ odd inputs put
$$
 \lambda_C=n_C\ln2-s_C\ln3
 =\sum_{x\in C,\ x\ {\rm odd}}\ln(1+1/(3x))>0.
$$
The identity follows by multiplying all the shortened steps. Let $L=3\cdot2^{123}$. We prove
$$
 \boxed{\displaystyle \sum_{C:\ \min C>L}\lambda_C < 0.018747.}
$$

### A bound on each interval

Take any finite collection of these cycles and let $S$ contain their odd states. Every $F^j$ permutes $S$. For $k\ge123$ define
$$
 X_k=3\cdot2^{k+1},\qquad
 A_k=\#(S\cap[1,X_k]),\qquad j=\lfloor6309k/10000\rfloor.
$$
We have $X_{122}=L$ and $A_{122}=0$. Write $E_j(x)$ for the number of shortened steps required for the next $j$ odd returns from $x$. Then
$$
 \boxed{\displaystyle A_k-A_{k-1}\le 2\sum_{i=j}^k\binom{k}{i}.} \tag{1}
$$

Indeed, if $E_j(x)\ge k+1$ then
$$
 \frac{F^j(x)}x\le\frac{(3+1/L)^j}{2^{k+1}}<\frac12 .
$$
The last inequality follows from $3+1/L<3.0001$ and $3.0001^{6309}<2^{10000}$. All odd inputs on the path exceed $L$, even if the path goes around its cycle more than once. Among $x\in S$ up to $X_k$, injectivity allows at most $A_{k-1}$ such inputs, since their images are below $X_k/2=X_{k-1}$.

The other inputs have at least $j$ odd positions among $T(x),\ldots,T^k(x)$. Each prescribed string of $k$ parities here, with the initial parity fixed to odd, specifies exactly one class of odd $x\bmod2^{k+1}$. Subtracting the affine equations for equal parity words proves injectivity on representatives and the number of strings gives bijectivity. Up to $X_k$ the class has three representatives, exactly two of which are units modulo three. This proves (1). The proof does not require each point in the upper half to have many odd steps. It bounds the **count** in the upper half by cancellation of the lower-half count.

### Adding the intervals

Use $\ln(1+1/(3x))<1/(3x)$ and $x>X_{k-1}=3\cdot2^k$ in the $k$-th interval. Then
$$
 \sum_C\lambda_C\le
 \frac29\sum_{k\ge123} 2^{-k}\sum_{i=\lfloor6309k/10000\rfloor}^k\binom{k}{i}.
$$
The terms through $k=512$ total less than $0.0187458$. For the rest use $t=5/3$ and $j\ge0.63k-1$. The inner sum divided by $2^k$ is at most
$$
 t^{-j}\left(\frac{1+t}2\right)^k
 \le \frac53\left(\frac{4/3}{(5/3)^{0.63}}\right)^k
 \le \frac53(0.967)^k.
$$
The tail with its prefactor is less than $0.0000004$. All comparisons reduce to integer arithmetic. The same strict numerical bound follows for the collection of all cycles by taking the supremum of finite sums. A larger lower threshold $X_{K-1}$ allows the sum to start at any $K\ge123$.

## 3. Consequence for a specified period and odd count

For any nonempty odd part, the smallest state $m$ is odd and
$$
 \lambda_C\ge\ln(1+1/(3m))>1/(3m+1).
$$
Thus if $0<\lambda=n\ln2-s\ln3\le1/(3L+1)$ every cycle with this pair has minimum above $L$. The number $K(n,s)$ of distinct primitive cycles with this pair obeys
$$
 K(n,s)\lambda < 0.018747 .
$$
For the [example pair](Reverse-anchor.md), $n=58747876685935641174643852319853461199$ and $s=37065783360303743706198517700062797662$. The checked enclosure is $8653\cdot10^{-42}<\lambda<8654\cdot10^{-42}<1/(3L+1)$. Hence $K(n,s)<2.17\cdot10^{36}$. This counts actual cycles up to rotation. The earlier [forward prefix calculation](Reverse-addresses.md) gave an upper bound of about $3.67\cdot10^{68}$ on candidate minima. The collective bound uses injectivity across cycles and has no way to identify which candidate, if any, survives.

**Limit.** A single very small positive $\lambda$ fits easily in this bound. The sum estimate therefore cannot by itself rule out even one such cycle. The unresolved question is how to force a larger contribution or a much smaller capacity for the particular period. Escape is a separate question.

## Reproduction

Run [shared_targets.py](../experiments/shared_targets.py) in the experiments directory with Python 3.10 or newer and assertions enabled. It imports inverse_layers.py and reverse_anchor.py. It checks the branch table, the ten ancestors by direct forward steps, 65,532 odd unit inputs on the parity grids through $k=14$, the finite sum by two binomial computations, the infinite tail and the example logarithms. These are exact checks of a paper argument. No Lean verification is claimed.
