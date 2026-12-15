# A uniform sparsity rule for positive cycle periods

Write $n$ for the least period of a positive integer cycle of the shortened Collatz map and $s$ for its odd count. Count each pair $(n,s)$ once even if more than one cycle realizes it. These results have **no restriction on the ratio of the largest and smallest states**.

* With the verified floor $2^{71}$ for nontrivial cycles, **every** interval of a trillion consecutive positive integers contains fewer than 434,000 distinct nontrivial period lengths. Two distinct nontrivial lengths cannot differ by 1 through 7. At most one pair of lengths can differ by 8 across the entire positive axis.
* Without a verification premise, in any interval of $N$ consecutive lengths, all but $o(N^{0.4872})$ realized count pairs lie on one affine line determined by the interval before looking at any cycles. The total number is $o(N^{0.668})$, uniformly in the location of the interval, using the two-sided logarithmic estimate in §5. For lengths $1$ through $N$ we choose an exceptional line that passes through the origin, so the number of different odd fractions is $o(N^{0.4872})$.

The [adaptive cutoff](Adaptive-period.md) sharpens the finite bounds to fewer than 336,000 distinct lengths per trillion and a minimum difference of 19. These restrictions concern distinct periods and count pairs. They do not bound the number of orbits at each pair or exclude a single cycle. The proof uses a shared budget for odd inputs, related to [the floor-conditioned estimate](Floor-conditioned-budget.md), and a plane lattice count. [Exact checks](../experiments/period_thinning.py) · [Results](../experiments/period_thinning_results.txt). This is a paper argument, without a formalization or a priority claim.

## 1. The shared budget

Let $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. For a cycle $C$ let
$$
 \lambda_C=n\ln 2-s\ln 3=\sum_{x\text{ odd in }C}\ln(1+1/(3x))>0 .
$$
We may work simultaneously with any collection of distinct cycles, counting rotations only once. They are disjoint by determinism. On the union of their odd inputs the next odd return $F$ is a permutation. Write $A(X)$ for the number of these odd inputs below $X$.

For integers $c,k\ge1$ and $0\le j\le k$,
$$
 A(c2^k)\le A(c3^j)+(c-\lfloor c/3\rfloor)
                  \sum_{w=j+1}^k\binom{k-1}{w-1}. \tag{1}
$$
Indeed, for $x<c2^k$ with $w$ odd inputs in the first $k$ steps, $T^k x<c3^w$. Inductively $T^i x\le c2^{k-i}3^{S_i}-1$ where $S_i$ counts the odd inputs among the first $i$ steps. If $w\le j$, then $F^j x$ occurs at or after time $k$ for an odd start, since a strictly earlier occurrence would make $w\ge j+1$. Getting there adds exactly $j-w$ odd steps, each increasing the input by a factor at most 3. Hence $F^j x<c3^j$. These images are distinct. If $w>j$, a fixed word of length $k$ determines a residue modulo $2^k$ by subtraction of the two affine endpoint relations. Every residue has $c$ representatives in $[0,c2^k)$, including at least $\lfloor c/3\rfloor$ multiples of 3. No periodic input is a multiple of 3 since odd steps always produce a unit modulo 3 and even steps preserve units. Counting words beginning with 1 proves (1).

Put $p=\log_3 2$, $\alpha=H_2(p)<.94996$ and $\beta=.94997$, using binary entropy. At $c=1$, $j=\lfloor(k-1)p\rfloor$, the first term is at most $A(2^{k-1})$ and the second term is at most $2\cdot 2^{\alpha k}$. To see the latter, set $u=p/(1-p)\in(1,2)$, enlarge to all words of weight $w>(k-1)p$ and bound their number by $(1+u)^k u^{-(k-1)p}$. This gives $A(X)=O(X^\alpha)$ for the union of all cycles. By dyadic summation and subadditivity of the power $\beta$,
$$
 \sum_C \lambda_C^\beta
 \le \sum_{x\text{ odd periodic}}(3x)^{-\beta}<\infty. \tag{2}
$$
No estimate on an individual cycle's maximum is used.

## 2. A concrete bound for all nontrivial cycles together

Use only the nontrivial cycles in this section. Assume the reported verification below $2^{71}$ by [Bařina's project](https://pcbarina.fit.vut.cz/), so $A(2^{71})=0$. The checker sorts the endpoints $P_i=c2^k$ in $(2^{71},2^{512}]$ with $1\le c\le24$ and $60\le k\le512$, removing duplicates and inserting $P_0=2^{71}$. Starting at $U_0=0$, bound $A(P_i)$ by $U_i$, the minimum right side of (1) over the representations of $P_i$ and $j$ from $\lfloor .63k\rfloor-10$ through $\lfloor .63k\rfloor+1$. Round $c3^j$ up to the next endpoint at or above it, including $P_0$, and use that endpoint's $U$ only if it is already computed. Any one such choice suffices, and every step has one.

Using $K=512$, $P_m=2^K$, $\rho=.967>2^{\alpha-1}$ and the recurrence at the end of §1,
$$
 3\sum_C\lambda_C
 \le\int_{2^{71}}^\infty A(X)\frac{dX}{X^2}
 \le\sum_{i=1}^m U_i\left(\frac1{P_{i-1}}-\frac1{P_i}\right)
 +2^{-K}U_m+\frac{4\rho^{K+1}}{1-\rho}.
$$
The tail is at most $\sum_{k>K}2^{-k}A(2^k)$, and each increment $2\cdot2^{\alpha j}$ for $j>K$ contributes at most $4\rho^j$. Exact summation gives
$$
 \boxed{\sum_C\lambda_C < B=.08651 .}
$$
This computation is for the floor $2^{71}$, different from the higher floor in [the merged endpoint estimate](Merged-endpoint-budget.md).

## 3. A rule for spacing candidate lengths

Since $B<(\ln3)/2$, any nontrivial cycle has $s=\lfloor np\rfloor$. Each distinct nontrivial period $n$ has one charge $\lambda(n)=(\ln3)\{np\}$ and the sum of those charges is below $B$.

For a fixed positive integer $d$ put $b_d=\min_{r\in\mathbb Z}|d\ln2-r\ln3|$. Every pair of lengths $n,n+d$ has signed charge difference $d\ln2-r\ln3$ in $(-B,B)$, so the nearest integer $r$ is forced and the sign is the same for all such pairs. Charge each pair to the more expensive length. It is unique to that pair for this lag, and costs at least $b_d$. Consequently the number of pairs is less than $B/b_d$. The checker verifies $b_d>B$ for $1\le d\le7$ and $2b_8>B$.

For a window of $10^{12}$ consecutive integers, take $a=753110839881$ and $q=1193652440098$. The checked relations $\gcd(a,q)=1$ and $|p-a/q|<1/q^2$ put the phases of these integers within $1/q$ of a translated grid of mesh $1/q$ with no repeated grid point. The translation uses the true phase at the beginning of the window, regardless of how large that position is. Thus the number of points in an arc of length $t$ is at most $qt+3$. If there were $R=434000$ distinct periods in that window, sorting their charges would give a total at least
$$
 \frac{\ln3}{q}\sum_{j=4}^R(j-3)=\frac{(R-3)(R-2)\ln3}{2q}> B .
$$
This proves the stated finite restriction.

## 4. One arithmetic line, then few exceptions

Return to all cycles with no verified floor. Put $\Lambda(n,s)=n\ln2-s\ln3$. Given an interval $I$ of $N$ consecutive positive integers, choose two integer vectors by arithmetic alone.

* Let $A$ minimize the positive value $\Lambda(n,s)$ for $n\in I$ and $s\in\mathbb Z$. This uses $s=\lfloor np\rfloor$.
* Let $D=(q,a)$ minimize the positive value $\Lambda(q,a)$ for $1\le|q|\le N$ and $a\in\mathbb Z$. Equivalently minimize the absolute gap for positive $q\le N$, then orient the vector to give a positive gap.

Both are unique by irrationality. The direction $D$ is primitive by minimality. The exceptional line is $A+\mathbb R D$. When $I=[1,N]$ this line need not pass through the origin if the best absolute approximation is on the opposite side. For that initial interval we take **instead** the line $\mathbb R A$ and use the variant below.

Order distinct realized pairs not on the exceptional line by increasing gap. Let $t$ be the $j$th gap and take those first $j$ points. They and $A$ have gaps in $(0,t]$. The difference from $A$ to the first such point has nonzero first coordinate of absolute value at most $N$, or else has gap at least $\ln3$. In either case $\Lambda(D)\le t$ by minimality, since $\Lambda(D)\le\ln2$. Add $A+D$. All $j+2$ points are distinct and noncollinear as a collection. In the coordinates $(n,np-s)$, which preserve area up to sign, they fit inside a rectangle of width $2N$ and height $2t/\ln3$. A triangulation of their convex hull including all the points as vertices has at least $j$ triangles. Indeed a polygon with $b$ boundary points including the collinear subdivision points contributes $b-2$ triangles and each inserted interior point adds two. Each triangle has area at least $1/2$ by the integer determinant in the original coordinates. Therefore
$$
 t\ge\frac{j\ln3}{8N}. \tag{3}
$$
For $I=[1,N]$ using line $\mathbb R A$, add the origin instead of $A+D$. The rectangle has width $N$ and height $t/\ln3$, proving (3) with 2 instead of 8. The positive-minimum vector $A$ is primitive in this case.

If $M$ off-line pairs are realized, (2) and (3) imply $M^{1+\beta}=O(N^\beta)$ by summing $j^\beta$. Thus $M=o(N^{.4872})$. This already bounds the number of different fractions $s/n$ for periods at most $N$, since the exceptional ray contributes just one. The argument has no Diophantine input beyond irrationality.

For $R\ge2$ distinct realized points on the line, let $(q,a)$ denote its primitive direction with positive gap (use $A$ for the initial interval). Integer points on a line with this direction are spaced by integer multiples of $(q,a)$ by Bézout's identity. Hence $(R-1)|q|\le N$. Their gaps are positive and increase by at least $\Lambda(q,a)$ in line order. Section 5 gives $\Lambda(q,a)\gg |q|^{-\kappa}$ with $\kappa=4.13$. By (2),
$$
 1\gg\sum_{j=1}^{R-1}(j\Lambda(q,a))^\beta
 \gg (R-1)^{1+\beta+\kappa\beta}N^{-\kappa\beta}.
$$
Since $\kappa\beta/(1+\beta+\kappa\beta)<.668$, this gives the uniform total bound. The constants are independent of the interval's location.

## 5. Both signs of the logarithmic gap

For $n\ge2^{10^6}$ and integer $s$ we use
$$
 |n\ln2-s\ln3|>n^{-4.13}.
$$
The positive case is [the signed Padé estimate, §5](Signed-pade.md) for $0\le s<np$, and is immediate for $s<0$. The negative case is immediate for $s\ge 2n/3$, since $9>8$. In the remaining case $np<s<2n/3$ use the notation there, taking $k=\lceil(\ln n+12)/2.832\rceil$ and multiplying its kernel $F(x)$ by $y-100$, with $y=(x-35)^2$. This reverses both integral signs on $0<y<49$ so the combined integral $I$ after denominator clearing is positive. The polynomial part now has degree at most $2k+2$. Use $T=70\cdot2^k L_{2k+3}$, where $L_d=\operatorname{lcm}(1,\ldots,d)$. The pole order remains $2k+1$ and the extra polynomial factor is integral at $x=840w$ as a polynomial in $w$, so the divisibility proof there is unchanged.

At the residue extraction the extra factor becomes $1125+1225t$. Splitting every linear factor as $a(1+t)+(1225-a)t$ now gives binomial coefficients $\binom{3k+3/2-j}{2k-j}$ for $0\le j\le2k$, positive and bounded by $\binom{3k+2-j}{2k-j}$. The positive residue $A_1$ therefore has the same majorant times $3525$, the value of the extra factor at $t=2400/1225$. The absolute integrand gains at most a factor of 100. Applying the lcm bound $\ln L_d<1.00135d$ for $d\ge488000$ from the same proof gives
$$
 0<I<n\exp(11-2.832k)<1/2,\qquad 0<TA_1<\exp(20+11.6958k).
$$
Now $I-TA_1(n\ln2-s\ln3)$ is a strictly positive integer. It gives the asserted lower bound since
$$
 \frac{11.6958}{2.832}+\frac{21+11.6958(1+12/2.832)}{693147}<4.13.
$$
For smaller positive $n$ there is a positive uniform implied constant by irrationality, taking the minimum over finitely many nearest integers. Reversing both signs handles negative first coordinates. The [checker](../experiments/period_thinning.py) uses the rational logarithm routine in [signed_pade.py](../experiments/signed_pade.py). The common kernel and lcm estimates should be checked there as well.
