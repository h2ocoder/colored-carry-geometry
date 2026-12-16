# Counting every triple collision on one stretch

For a fixed real $3<R<9/2$ let $T$ be the length of **any** stretch of distinct positive integer inputs to the shortened Collatz map, all between $m$ and $Rm$. It need not close. As $m\to\infty$,

$$
 T\le m^{\theta(R)+o(1)},\qquad
 \theta(R)=\frac{\log_2(16/5)}3\log_3(R/3).
$$

In particular $T\le m^{.194}$ for sufficiently large $m$ at $R=4.39$. The bound applies anywhere on the orbit. [Escape time](Escape-time.md) gives a stronger length bound by using four separate pools. Here the additional conclusion is a bound on the number of collisions without separating the pools. It does not require a computational floor for cycles. It uses the [two-sided logarithmic estimate](Period-thinning.md#5-both-signs-of-the-logarithmic-gap). The proof below combines common roots from [Block dilations](Block-dilations.md) with power sums from [Dilated triples](Dilated-triples.md). The key improvement is to count **all** triple collisions, including those inside one residue class. This gives the collision entropy constant $\log_2(16/5)$ in place of the larger Shannon constant.

## 1. A common family of relations

Fix $W$ strictly between $\log_3(R/3)$ and $\beta=1-\log_3 2$. Write $p=1-\beta$. We can assume $T>100(\log_2 m+100)$ since smaller $T$ satisfy the conclusion. The argument is asymptotic in $T$ with $W$ fixed. All implicit constants may depend on $R,W$.

We describe the small changes to [Block dilations, §§1–5](Block-dilations.md) so the use of that proof for arbitrary $R$ is precise.

* Use the same variables $Y_i=2x_i+1$, $S_i$ the preceding odd count, $Q_i=3^{S_i}/2^i$, $v_i=\log_3(Y_i/(2m+1))$, and $v_i=v_0+\log_3 Q_i+\eta_i$ with $0\le\eta_i\le T/(2m\ln 3)$. Distinctness gives $m>T/5$ for large $T$. The preliminary argument proving $m>T^{1.2}$ works unchanged with interval length $\nu$ in place of $.001$, choosing $\log_3(R/3)+2\nu<W$. On windows of length $\lceil\log_2 T\rceil$ the drift is below $\nu$ for large $T$. Ambiguity lies on an arc of length below $W$, so the same $2/3$ word bound applies. The multiplicity is at most $1+Rm/2^{\lceil\log_2 T\rceil}$. Hence $\eta_i=o(1)$.
* Set $d=\lfloor T/500\rfloor$. Choose the set $I$ of starts $j<d$ with $v_j\in[.5,.5+\tau]$, where $\tau$ is a fixed sufficiently small positive constant. In the frames use padding $\epsilon$ with $0<\epsilon<W-\log_3(R/3)$ and $\epsilon<.01$. Take $\tau<\min(2^{-36},\epsilon/100)$ and $a=.5-v_0-\tau$. Then $0\le\log_3 Q_j-a\le2\tau$ once $\max\eta_i<\tau$. The frames for $1\le r\le31$ work because $62\tau+\tau<\epsilon$. Initial digits vanish for $r=1$. All variable positions satisfy $z_t\le W$.
* We have $|I|\sim\tau d$ and for each modulus $q>1000$ every residue class occupies less than $.01|I|$. Indeed for $q>1000/\tau$ this follows by counting the whole class. For the remaining finitely many moduli, the phases in each progression are uniformly distributed, uniformly in the starting angle. To see this, approximate the irrational increment by a reduced fraction with arbitrarily large denominator $b$ and error below $b^{-2}$, using the pigeonhole principle. On each block of $b$ terms restart the grid at the true phase of the first term. The discrepancy per block in any arc is $O(1/b)$ in proportion, plus $O(\max\eta_i)$ for the drift. Let $T$ grow first and then $b$. The phase near $.5$ has only the lower level.
* Include **all** nonzero signed multiplicity differences $c$ of two triples from $I$ with equal $Y$ sums, allowing repetitions and cancellation. Thus $\sum |c_j|\le6$. The recurrence and dilations still work, since parity sums on either side are between 0 and 3. Add dilation $5$ to $1,7,13,19,25,31$. The initial difference is bounded by $18(2Rm+1)<180m$ and a triple sum is below $90m$, so the same window length works. The common gcd argument applies with the same degree bound. For each nonzero root, grouping by equal sixth powers forces each occupied group to have at least two distinct indices, since each coefficient on the support is nonzero. A repeated root forces at least three distinct indices in each group. The slope denominators exceed 1000 by $2\tau<.0009$.
* Thus if collisions exist, the same proof gives either two roots of different slopes or a repeated nonzero root, and three disjoint pools of size $\gg T$ with distinct mixed sums. If there are no collisions, simply split $I$. In the entropy estimate the number of variable positions among $\ell=\lceil\log_2 m\rceil+10$ offsets is at most $(W+o(1))\ell$ by the same rotation argument. Consequently
$$
 3\log_2 T\le 1.812(W+o(1))\log_2 m+O(1).
$$
Since $1.812\cdot .36908\cdot4.4<3$, we may assume throughout that $m\ge T^{4.4}$ for sufficiently large $T$.

## 2. Two different slopes

Write $E_3$ for the number of ordered sextuples from $I$ with equal triple sums of $Y$, counting repetitions. We show $E_3=O(T^3)$. Cancel common entries. Empty support contributes at most $6|I|^3$. For any nonempty support, place the points $(j,S_j)$ in a bipartite graph. The left vertices are occupied lines parallel to the first slope and the right vertices are occupied lines parallel to the second slope. Each point gives an edge between its two lines. The graph is simple since two such lines intersect in at most one point. Every vertex has degree at least two by the group condition.

There are at most six edges. Thus each side has two or three vertices. With two on one side the graph is $K_{2,2}$ or $K_{2,3}$, and with three on both sides it is a six-cycle. In each case two or three edges suffice to meet every vertex, by inspection. Specifying those indices determines all the lines and hence all other indices, up to constantly many graph choices. In the four-edge case allow one further index for a possible canceled pair. In the six-edge case no pair was canceled. Multiplicities and placements have boundedly many choices, proving the claim in this case.

## 3. One repeated slope

Fix a repeated nonzero root, of slope $s/q$ in lowest terms, $q>0$. Each group of equal sixth powers uses at least four **occurrences** after cancellation. Indeed two distinct indices cannot satisfy the derivative condition. For three occurrences at three distinct indices, the signed complex values $u_i=c_i Q_i\lambda^i$ have equal nonzero magnitude. The equations $\sum u_i=\sum i u_i=0$ force their ratios to be real by elimination. Three real numbers of equal nonzero magnitude cannot sum to zero. Thus there is only one group. All indices remaining after cancellation lie on one line of slope $s/q$ and in one residue class modulo $q$. Either two or three entries remain on each side.

Put $L=1+T/q$, $\Delta=|s-qp|$, and $D=T/m\le T^{-3.4}$. On such a line $w_i=3^{-a}Q_i$ varies geometrically with ratio $3^{\pm\Delta}$ per step of $q$. The values lie within $2^{-28}$ of 1. Thus in any interval of length $h$ there are $O(1+h/\Delta)$ such indices by the mean value theorem. We also have $\Delta\gg q^{-4.13}$ from [the two-sided estimate](Period-thinning.md#5-both-signs-of-the-logarithmic-gap).

Two observations give control when a residue class is large.

1. Each collision satisfies $|\sum c_j w_j^r|\ll D$ for $r=1,5,7$. In fact the dilated normalized sum vanishes at time zero by the argument of [Block dilations, §2](Block-dilations.md). Removing its common factor gives $\sum c_j w_j^r 3^{\eta_{rj}}=0$. Apply [Dilated triples, §4](Dilated-triples.md) to the two original triples. Each right value lies within $O(D^{1/3})$ of a left value.
2. When only two right entries are unknown, their sum and the sum of their fifth powers are prescribed up to $O(D)$. Hence the first of them has $O(1+\sqrt D/\Delta)$ possibilities on the line. To prove this, fix one possible pair $u,v$ and put $b=u+v$. Any other pair $x,y$ has $y=b-x+O(D)$ and $|x^5+(b-x)^5-u^5-v^5|\ll D$. On the relevant interval both arguments lie between $1/2$ and $3/2$. The function $x^5+(b-x)^5$ has second derivative bounded below by a positive constant and is symmetric about $b/2$. On either side, a value interval of width $O(D)$ has inverse image of length $O(\sqrt D)$ by integrating the derivative from the nearer endpoint. Once the first entry is fixed the last one is unique by the exact $Y$ sum and distinctness.

For $q\ge T^{1/2}$, choose one index, all other residual indices but the last in the same class, and use exact equality for the last. This costs $O(TL^4)$ for full triples or $O(T^2 L^2)$ with one canceled pair. Both are $O(T^3)$.

Otherwise write $q=T^u$, $0\le u\le1/2$. For full triples choose the left side in $O(TL^2)$ ways. By observation 1 the first right entry has $O(\min(L,1+D^{1/3}/\Delta))$ choices. Observation 2 bounds the remaining pair. This gives a power of $T$ of at most

$$
 3-2u+\min(1-u,\max(0,4.13u-3.4/3))+\max(0,4.13u-1.7)\le 3.
$$

For $u\le1/3$ use the second term of the minimum and $4.13u-3.4/3\le 2u$. For $1/3\le u\le1/2$ use $1-u$ and $4.13u-1.7\le3u-1$. With one canceled pair the cost is $O(T^2 L(1+\sqrt D/\Delta))=O(T^3)$ since $4.13u-1.7\le u$. This proves the claim including repeated positions.

## 4. Closing the estimate

Give the rows in $I$ equal mass and use their level digits on the variable positions in the first $\ell$ offsets. Equality of two sums of three digit vectors implies equality of their initial $Y$ sums by odd invertibility and the size bound, just as in [Block dilations, §5](Block-dilations.md). If there are $V$ variable positions, the probability of a collision is therefore at most $E_3/|I|^6=O(T^{-3})$. On the other hand the Fourier averaging calculation in [Dilated triples, §5](Dilated-triples.md) bounds it below by $(20/64)^V$. It follows that
$$
 3\log_2 T\le \log_2(16/5)\,(W+o(1))\log_2 m+O(1).
$$
First take the upper limit of $\log T/\log m$, then let $W$ decrease to $\log_3(R/3)$. This proves the asserted estimate. This is a paper proof. It does not assert that any given orbit must eventually drop below its starting value.

