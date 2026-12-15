# Counting the possible ternary addresses of a cycle minimum

Use the shortened map. Write $n,s$ for the period and odd count of a hypothetical nontrivial primitive positive integer cycle and $m$ for its minimum. Assume $m\le H$ with $H$ a positive integer. For $1\le r<s$, let $e_j$ be the distance back from $m$ to the $j$-th preceding odd input. Its address is the single residue
$$
 a=\sum_{j=1}^r 3^{j-1}2^{-e_j}\pmod{3^{r+1}}.
$$

**At the [38-digit clock](Reverse-anchor.md), fewer than 1.36 per million of the unit addresses modulo $3^{157}$ can occur at a cycle minimum.** This counts residue classes. Different histories can yield the same residue and their multiplicities can differ. There is no probability estimate for parity words or integer orbits.

## Why count all units?

The first term makes $a$ a unit. Conversely, each unit class occurs in a short, locally valid inverse history before the global height condition is imposed. To see this, take any representative $a_0$ of the desired class. For $j=1,\ldots,r$ choose $2\le b_j\le7$ such that
$$
 2^{b_j}a_{j-1}\equiv
 \begin{cases}4\bmod9&j<r,\\ 1\bmod9&j=r.\end{cases}
 \qquad a_j=(2^{b_j}a_{j-1}-1)/3.
$$
These six consecutive powers of two give every unit modulo 9. Thus all intermediate $a_j$ are units and $3\mid a_r$. Putting $e_j=b_1+\cdots+b_j$, iteration recovers the desired address because the remainder $3^r2^{-e_r}a_r$ vanishes modulo $3^{r+1}$.

The [inverse word test](Reverse-anchor.md) requires
$$
 m\equiv a\pmod{3^r},\qquad m\not\equiv a\pmod{3^{r+1}}. \tag{1}
$$
The first congruence makes the previous odd inputs integral. The second ensures the earliest one is a unit modulo 3, as it must be in a cycle. With no cap there are infinitely many such $m\equiv3\bmod4$ by the Chinese remainder theorem. Every inverse gap takes an odd target $x>1$ back to $(2^{b_j}x-1)/3>x$ since $b_j\ge2$. The intermediate even predecessors also exceed $x$. The first two forward steps from $m$ are both odd and increase it. This establishes local feasibility only. At the specified clock $7r$ steps fit easily and there is room for the remaining counts.

## A finite bound using forward prefixes

Choose $1\le f<n$ and a positive integer threshold $X$. Define $k_j$ by $3^{k_j}<2^j<3^{k_j+1}$. Suppose
$$
 (3X+1)^{k_j}<2^j X^{k_j}\qquad(1\le j\le f). \tag{2}
$$
If $m\ge X$ and the first $j$ steps have $k$ odd inputs, then
$$
 \frac{T^j(m)}m\le\frac{(3+1/X)^k}{2^j}.
$$
Indeed all inputs are at least $m$. As $T^j(m)>m$, (2) forces $k>k_j$ at every prefix. Count these binary words by setting $A_{0,0}=1$, using zero outside $0\le k\le j$, and taking
$$
 A_{j,k}=\mathbf1_{k>k_j}(A_{j-1,k}+A_{j-1,k-1}),\qquad
 B_f=\sum_k A_{f,k}.
$$
Each word determines a single starting residue modulo $2^f$ by [parity coding](../lean/ColoredCarry/PrefixGap.lean). There are at most $u=\lceil H/2^f\rceil$ positive representatives of this class up to $H$. At most $u-\lfloor u/3\rfloor$ are units modulo 3 since the progression has step coprime to three. Include the smaller minima by adding $X$. Each possible minimum admits exactly two unit addresses in (1), so the fraction of all $2\cdot3^r$ unit addresses is at most
$$
 \min\left(1,\frac{X+(u-\lfloor u/3\rfloor)B_f}{3^r}\right). \tag{3}
$$
No independence assumption enters this bound.

## Exact numerical check

Use $n=58747876685935641174643852319853461199$, $s=37065783360303743706198517700062797662$ and the integer cap from [the inverse calculation](Reverse-anchor.md). Put $r=156$, $f=243$ and $X=2^{20}$. All 243 comparisons in (2) hold. We obtain $u=73$, at most 49 eligible representatives per word, and
$$
 B_f=7482621155598206496549762125839207084858150083360820298856554448335.
$$
The numerator of (3) remains a 69-digit upper bound on the number of minima. The fraction is strictly below $136/10^8$. A numerical improvement in the fraction alone would still leave the problem of ruling out every surviving address.

Run [reverse_addresses.py](../experiments/reverse_addresses.py) beside [reverse_anchor.py](../experiments/reverse_anchor.py) with Python 3.9 or later and assertions enabled. Besides the exact count and constants, it checks local realizability for all 6,558 unit classes for $1\le r\le7$ and six large examples. The argument is a paper proof with integer checks.
