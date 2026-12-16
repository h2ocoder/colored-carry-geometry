# Distinct nontrivial cycle lengths must differ by at least 19

Use the shortened Collatz map $T$, next odd return $F$, and notation of [Period thinning](Period-thinning.md). Under the reported [verification below $L=2^{71}$](https://pcbarina.fit.vut.cz/), the sum over **all** distinct nontrivial positive cycles obeys
$$
 \sum_C (n_C\ln2-s_C\ln3)<.05191.
$$
This improves §§2–3 there. Distinct nontrivial least periods cannot differ by 1 through 18. At most three pairs of distinct lengths differ by 19 globally. Every trillion consecutive lengths contain fewer than 336,000 distinct nontrivial least periods. These are restrictions on coexistence. They allow a single nontrivial cycle.

[Exact checker](../experiments/adaptive_period.py) · [Output](../experiments/adaptive_period_results.txt). The proof combines the shared budget with the idea of merging coincident images from [the endpoint estimate](Merged-endpoint-budget.md). It needs no assumption on the largest state.

## The cutoff identity

Let $A(X)$ count odd inputs below $X$ on the union of all nontrivial cycles. Fix positive integers $j,f$. For odd $x<X$, write $F^j x=T^d x$, where the return time $d$ includes exactly $j$ odd inputs at times $0,\ldots,d-1$ and the input at time $d$ is also odd. Then
$$
 F^j x\ge f3^j\quad\Longleftrightarrow\quad x\ge f2^d.
$$
Indeed, write $x=r+2^d u$, $0\le r<2^d$. The first $d$ bits agree with those of $r$, and $T^d x=T^d r+3^j u$, with $0\le T^d r<3^j$ by the image bound in §1 of Period thinning. The threshold therefore amounts to $u\ge f$.

The inputs below the image cutoff contribute at most $A(f3^j)$ by the permutation property. For the rest, only $j\le d\le m$ need be considered, where $m=\lceil\log_2 X\rceil$. We bound the number for each $d$ separately. The freedom to vary $f$ independently of $X$ lets the cutoff adjust to each scale.

## Count possible images

Use $H=20$, $j>H$, $K=440$, $R=2^{60}$, and $m\le K$. Set $Z=X$ for $m<110$ and $Z=2^m$ otherwise. A path from $x<X$ that stays above the floor must satisfy
$$
 Z(1+1/R)3^{b_t}>2^t L \qquad (1\le t\le d),
$$
where $b_t$ counts odd inputs before time $t$. This follows from $T^t x\ge L$, the multiplicative upper bound $x(3+1/L)^{b_t}/2^t$, and the checked inequality $(1+1/(3L))^K<1+1/R$.

Write $x=r+2^H u$, $0\le r<2^H$. Enumerate odd residues $r$ and apply the first $H$ prefix tests. Group survivors by $(a,y)=(b_H,T^H r)$. Each group records which classes of $r\bmod 3$ occur. Form two counts by $a$, counting groups that have at least one class and groups that have at least two. The checker implements this for all $Z$ at once by storing the least admissible cutoff for each class. More precisely the test at step $t$ holds for integral $Z$ exactly when
$$
 Z>\left\lfloor\frac{2^t LR}{3^{b_t}(R+1)}\right\rfloor .
$$

Extend both lists of counts from $H$ through $d$ by appending either bit and enforcing the prefix test at each step. This is Pascal addition followed by setting disallowed entries to zero. Denote the counts at weight $j$ and length $d$ by $a_{d,j}$ and $b_{d,j}$. An entry counts a group and a suffix of $d-H$ bits. Append a forced odd bit at time $d$.

For each such choice $T^H x=y+3^a u$ has prescribed residue modulo $2^{d-H+1}$ by the suffix and forced bit. Thus $u$ lies in a single class modulo $2^{d-H+1}$. Because $f2^d\le x<X$, it lies in the half-open interval $[f2^{d-H},\lceil X/2^H\rceil)$. The possible $u$ form a subset of a string of at most
$$
 r_d=\max\left(0,\left\lceil\frac{\lceil X/2^d\rceil-f}{2}\right\rceil\right)
$$
consecutive members of that class. Each $u$ permits at most one periodic input here, since it fixes $T^H x$ and $T^H$ is injective on the union of cycles. If only one class of $r\bmod3$ survives, every third $u$ in the string forces $x$ divisible by 3 and is forbidden. The resulting bound is
$$
 A(X)\le A(f3^j)+\sum_{d=j}^m
 \left[a_{d,j}(r_d-\lfloor r_d/3\rfloor)+b_{d,j}\lfloor r_d/3\rfloor\right].
$$

## Exact integration

The checker begins at $A(L)=0$. Between $2^{m-1}$ and $2^m$ it uses $c$ equal subintervals, where $c=128,64,16,8,2$ on successive ranges ending at $m=96,144,210,270,440$. It also inserts every cutoff $f3^j$ between $L$ and $2^{200}$ for $f$ in the checker's list. At each endpoint $X$ take the best bound over $j=\lfloor.63m\rfloor-i$ for $1\le i\le5$ and the listed $f$, rounding $f3^j$ up to an already processed endpoint whenever possible. There are 8,962 subintervals in total.

Integrating these upper bounds and adding the geometric tail as in §2 of Period thinning with $K=440$ gives $\sum_C\lambda_C<51902191/10^9<.05191$. The checks of the lag costs and the translated rational grid in §3 there use this smaller bound. In particular $8\ln2-5\ln3>.05211$, making even a single pair at distance 8 impossible.
