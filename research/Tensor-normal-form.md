# What the three-observation tensor remembers

15 December 2026. Paper argument, with external input for the spectral and two-error bounds. All logarithms here are binary. The [original construction](Arithmetic-tensor-observations.md) uses future parity, past parity and a trace modulo $m$. If the first two labels each identify every selected input, **the only information left up to separate coordinate relabelling is the list of trace-fiber sizes**. We give the exact spectral value and matching constructions. This limits the use of this observation model as a source of extra arithmetic information.

## 1. Exact normal form and two different costs

Write $A,B,C$ for the three vertices of a unit equilateral triangle. Let $V\ge1$ be the number of selected inputs and let $r_w$ count inputs with trace $w$. There are $M$ nonempty fibers, $\sum_w r_w=V$, and $p_w=r_w/V$. Number the inputs in each fiber by $j=1,\ldots,r_w$. Injectivity at $A$ and $B$ permits the same relabelling at both sites, so after removing unused coordinates
$$
 T=\sum_w\sum_{j=1}^{r_w}
    e_{w,j}\otimes e_{w,j}\otimes e_w
   =\bigoplus_w \big(D_{AB}(r_w)\otimes e_w\big).
$$
Here $D_{AB}(r)$ is the identity wire of dimension $r$ between $A,B$. The sum is block diagonal at **all three** sites. Conversely the multiset of fiber sizes is recovered by counting support points in each $C$-slice. In particular, no ordering or arithmetic value of the labels survives arbitrary local coordinate permutations. Even arbitrary nonzero coefficients on these support points can be scaled away by an invertible diagonal map at $A$ for the exact complex spectral value. Such rescaling need not preserve error bounds.

For a wire product let $W$ be its total cost, the sum of the logarithms of the edge dimensions. For a sum of restrictions of products with costs $W_j$ use the aggregate bound
$$
 \mathcal C=\frac32\log\sum_j 2^{2W_j/3}.
$$
It is at most $\max_j W_j+\frac32\log K$ for $K$ summands. We allow arbitrary local linear maps at the three sites. In the single-product model only the three triangle edges are allowed. This distinction matters when reading the formulas below.

Use the planar theorem in [OpenAI, *Arithmetic tensor geometry*, December 11 edition, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex). Its compatible spectral functionals on this triangle have the form $H=\frac32\log\varphi$, with $\varphi$ additive on block direct sums and multiplicative on products. Each dimension-$r$ wire has value $\log r$. Every such $H$ thus has the same value on $T$:
$$
 H(T)=\frac32\log S,\qquad S=\sum_w r_w^{2/3},
 \qquad H(T)=\log V+\frac12 H_{2/3}(p),
$$
where $H_{2/3}(p)=3\log\sum_w p_w^{2/3}$ is Rényi entropy. Every representation has $\mathcal C\ge H(T)$ by taking the block direct sum of its products, then adding the outputs locally. The displayed normal form attains equality. Consequently the minimum aggregate cost is exactly $H(T)$. This functional does not measure the number of bits needed by a computer to describe an orbit.

If $r_w\le2^B$ for all $w$, then
$$
 \max\{\log V,\tfrac32\log M,\tfrac32\log V-B/2\}
 \le H(T)\le\log V+\tfrac12\log M .
$$
These follow from subadditivity of the power $2/3$, positivity, $r_w^{2/3}\ge2^{-B/3}r_w$ and Jensen's inequality. For instance the sizes $(1,1,1,5)$ and $(2,2,2,2)$ both give the same $V=8$ and $M=4$ and the same three cut ranks. Their spectral values are $\frac32\log(3+5^{2/3})$ and $4$, respectively.

For a **single product**, flattening across each singleton gives ranks $V,V,M$. Indeed the first two flattenings have distinct basis columns for distinct inputs, and the $M$ rows at the third site have disjoint nonempty supports. If the log dimensions on the triangle edges are $u,v,w$, the respective log rank bounds are $u+v,u+w,v+w$, in some order. Hence
$$
 W\ge\log V+\tfrac12\log M .
$$
Section 2 matches this to lower order. The two costs can differ on unequal fibers.

## 2. An explicit upper bound from three wires

First, a diagonal $D_{ABC}(R)$ of size $R$ can be obtained by separate coordinate maps from a triangle of wires of total cost at most
$$
 \tfrac32\log R+O(\sqrt{\log(2R)}).
$$
Here is the elementary progression-free construction. For a large integer $N$, let $S_0\subset\{0,\ldots,N-1\}$ be free of nonconstant three-term progressions and have size at least $N\,2^{-O(\sqrt{\log N})}$. To see this, take $d=\lfloor\sqrt{\log N}\rfloor$, $b=\lfloor N^{1/d}/2\rfloor$, and base-$2b$ integers with $d$ digits in $[0,b)$. Restrict to the most frequent squared Euclidean norm of the digit vectors. There are at most $1+d(b-1)^2$ possible squared norms. Sums of two digit vectors have no carries. On a fixed sphere the midpoint of distinct vectors has strictly smaller norm, proving the assertion. This is [Behrend's construction](https://doi.org/10.1073/pnas.32.12.331).

Use three wire indices $x,y,z$ in $[0,3N)$, with local coordinates $(x,y),(y,z),(z,x)$. At the three respective sites keep only pairs satisfying
$$
 0\le x<N,\ y-x\in S_0;\qquad
 z-y\in S_0;\qquad (z-x)/2\in S_0 .
$$
The three differences must agree by progression-freeness. So the surviving triples are exactly $(x,x+s,x+2s)$ for $0\le x<N,\ s\in S_0$. Each local pair recovers $(x,s)$, giving a diagonal of size $N|S_0|$. Choose $\log N=\frac12\log R+O(\sqrt{\log(2R)})$ with a sufficiently large positive correction and round up, then trim extra labels. All these maps have entries zero or one.

Now split each nonempty fiber into chunks of size at most $t=\lceil V/M\rceil$. The number $R$ of chunks is at most $V/t+M\le2M$. Form $D_{ABC}(R)\otimes D_{AB}(t)$. At $A,B$ send the chunk and within-chunk label to its input, killing padding. At $C$ merge chunk labels from the same fiber. The result is exactly $T$. Thus a single triangle product suffices at cost
$$
 \log V+\tfrac12\log M+O(\sqrt{\log(2M)}).
$$
For $T^{\otimes N}$ the counts become $V^N,M^N$, so the optimal single-product cost per copy converges to $\log V+\frac12\log M$. No low-cost representation has been assumed from Collatz dynamics. These constructions work for every map from $V$ labels onto $M$ traces.

## 3. Finite stability for errors on the entire tensor

Suppose
$$
 T=Z+G+L,\quad Z\in 2^{-b}\mathbb Z,\quad G\in2^q\mathbb Z
 \ \text{entrywise},\quad \|L\|_F\le\epsilon\sqrt V,
$$
where $b\ge0,q\ge1$ are integers. The approximation $Z$ is represented by the wire products being charged. For $\tau>\epsilon$ set $\delta=(\epsilon/\tau)^2$ and
$$
 S_\delta=\min_{\substack{U\subseteq\{w:r_w>0\}\\\sum_{w\in U}r_w\ge(1-\delta)V}}
       \sum_{w\in U} r_w^{2/3},\qquad
 J=1+\lfloor\log\max_w r_w\rfloor .
$$
Put $\gamma=\log(1+3\tau)+b/(b+q)$. For $\gamma<1/3$,
$$
 \mathcal C\ge
 \frac{1-3\gamma}{1-\gamma}
 \left(\frac32\log S_\delta-1-\frac32\log J\right)
 -\frac{3\log 3}{2(1-\gamma)} .
$$

For each trace $w$ sum the squared error over its $A$ rows, **including every column at $B,C$**. Discard fibers with energy greater than $\tau^2r_w$. Disjointness of row sets shows at most $\delta V$ rows were discarded. Sort the remaining fibers into buckets $t\le r_w<2t$ for powers of two $t$. Some bucket of $k$ labels has $kt^{2/3}\ge S_\delta/(2^{2/3}J)$. In each such fiber take the $t$ rows of least energy, their matching $B$ coordinates, and the $k$ trace labels at $C$. Their restricted error norm is at most $\tau\sqrt{kt}$ and the restricted tensor is
$$
 Y=D_{ABC}(k)\otimes D_{AB}(t),\qquad h=H(Y)=\tfrac32\log k+\log t .
$$
Thus $\|Y\|_F=\sqrt{kt}$ and its array has $k^3t^2$ entries, with log count $2h$. Coordinate restriction preserves the dyadic hypotheses. The two-error theorem cited in Section 1 gives $(1-\gamma)(h-\mathcal P(Z'))\le2\gamma h+\frac32\log 3$, where $Z'$ is the restriction and $\mathcal P$ is the supremum of the compatible spectral values. In using the upper bound $\gamma$ one can equivalently substitute it in the decreasing rearranged lower bound. Now $\mathcal C\ge\mathcal P(Z')$ and $h\ge\frac32\log S_\delta-1-\frac32\log J$, as required.

Trimming is essential. For $V$ large consider $k=\lfloor V^{9/10}\rfloor$ singleton fibers and one fiber of size $V-k$. The exact cost is $(1.35+o(1))\log V$. Dropping the singleton fibers leaves a wire costing $(1+o(1))\log V$ and incurs relative error $\sqrt{k/V}\to0$. Thus the original diagonal bound cannot simply use $\sqrt V$ for the error scale and keep every small fiber.

## 4. Exact asymptotic rates with smoothing

Here $T$ and its finite probability vector $p$ are fixed. Powers mean independent tensor copies of this array. They make no assertion that temporal windows on one path are independent.

For a probability vector $u$ on the occupied trace labels define
$$
 H_1(u)=-\sum_w u_w\log u_w,\quad
 D(u\|p)=\sum_w u_w\log(u_w/p_w),\quad
 R(u)=\sum_w u_w\log r_w .
$$
Use zero contribution at zero coordinates. For $\eta\ge0$ consider decompositions of $T^{\otimes N}$ as in Section 3 with $b_N/q_N\to0$, $\|L_N\|_F^2/V^N\to0$ and additionally $\|L_N\|_F^2/V^N\le2^{-\eta N+o(N)}$. The optimal aggregate and single-product rates per copy are respectively
$$
 \boxed{\max_{D(u\|p)\le\eta}\{\tfrac32 H_1(u)+R(u)\}},\qquad
 \boxed{\log V+\tfrac12\max_{D(u\|p)\le\eta} H_1(u)}.
$$
Each formula lower bounds the liminf for every admissible representation, and a sequence with that limit exists. In particular for vanishing relative error without a prescribed exponential rate ($\eta=0$), both reduce to
$$
 \log V+\tfrac12 H_1(p).
$$

**Proof.** Group length-$N$ trace strings by empirical frequency vector $u$ (a type). At most $(N+1)^M$ types occur. The number $k$ of strings in one type is $N!/\prod_w(Nu_w)!$, so $\log k=NH_1(u)+O_M(\log(N+1))$ by the elementary factorial estimate. All have the same multiplicity $t=2^{NR(u)}$. Their fraction of total squared norm is $kt/V^N=2^{-ND(u\|p)+O_M(\log(N+1))}$.

For $\eta>0$, choose any $u$ with $D(u\|p)<\eta$ and types tending to it. The squared error divided by $kt$ tends to zero even if all error were assigned to that type. When $\eta=0$, types with $\|u-p\|_1\le N^{-1/4}$ have total mass tending to one, by the variance of each coordinate of an empirical distribution with probabilities $p$. The errors restricted to their respective $A$ rows have total squared norm $o(V^N)$, so at least one such type has vanishing relative error. In either case select the balanced product $Y$ of that type as in Section 3, without any trimming. The external inequality gives the aggregate lower bound $\frac32\log k+\log t-o(N)$. Continuity and mixing the desired boundary distribution with $p$ approach the entire closed relative-entropy ball.

For one wire product also flatten across each singleton site. Across $A$ the target contains an identity matrix of size $V^N$ by selecting its distinct matched columns at $BC$. The same holds across $B$. Across $C$ select the $k$ rows of the chosen type. For each row choose a matched $AB$ column of least squared error, measuring the error in that column over **all** $C$ rows. The $t$ candidate columns per row are disjoint across labels and lie in the chosen type's $A$ slab. Hence the resulting $k$-by-$k$ identity has squared error at most $o(kt)/t=o(k)$. Apply the same external theorem to these three matrix restrictions with two vertices at unit distance, for which the spectral value is log rank. Their log ranks after approximation are at least $N\log V-o(N)$, $N\log V-o(N)$ and $\log k-o(N)$. Summing the three cut bounds and dividing by two proves the single-product lower bound.

For upper bounds retain exactly the types satisfying $D(u\|p)\le\eta+N^{-1/4}$ and represent the remaining entries by the real error. The polynomial type count proves both error conditions. Use $b_N=0,q_N=1,G_N=0$. Section 1 gives the aggregate cost by summing $kt^{2/3}$ over retained types before taking $\frac32\log$. Section 2 gives the single-product upper bound using at most $V^N$ retained inputs and the sum of $k$ over retained types as the trace count. Logarithms of these sums agree with their largest log summands to $O_M(\log(N+1))$. Compactness and continuity yield the two claimed limits.

For zero real error, every type can be used in the lower bound. The maxima without a divergence constraint are $\frac32\log S$ (optimizer proportional to $r_w^{2/3}$) and $\log V+\frac12\log M$ (uniform optimizer), by nonnegativity of relative entropy. In particular **integral modular errors alone do not reduce either exact one-shot lower bound**. Indeed if $b=0$ and $T-Z$ is divisible by $2^q$ entrywise, then $T^{\otimes N}-Z^{\otimes N}$ is also divisible by $2^q$. Tensoring a representation multiplies the corresponding cost by $N$. Apply the zero-real-error asymptotic lower bound and divide by $N$. This last argument needs integrality to preserve divisibility under tensoring.

## 5. How many eligible inputs must exist?

Suppose $V_0$ of the $n$ distinct positive inputs are at most $H\ge2$. Put $\ell=\lceil\log_2 H\rceil$, $s=\lceil\log_3 H\rceil$, and $a=\ell+2s$. For any past length $d\ge a$, at least
$$
 V_0-d-\ell-a\lceil n/(d+1)\rceil
$$
low inputs have both full windows and at least $s$ past odd steps. Indeed divide the inputs into chunks of length $d+1$, with a possible shorter last chunk. In a chunk having any low input, let $i_0$ be the first. A later low input $i$ at distance $a\le j=i-i_0\le d$ satisfies $1\le x_i\le H2^{2S-j}$, since an odd step at most doubles a positive integer and an even step halves it. Thus $S\ge s$ odd steps occur between $i_0$ and $i$. There are at most $a$ low inputs in the earlier part of each chunk. Discard at most $d+\ell$ boundary inputs as well. Equal future words force a difference divisible by $2^\ell$, equal past words force a difference divisible by $3^s$, and each difference has absolute value less than $H$. This proves the requisite two injections with an explicit boundary cost.

One can replace the loss $a\lceil n/(d+1)\rceil$ by the smaller of that bound and
$$
 \min\{ n-V_0,\ a\lfloor(n-V_0)/(d-a+1)\rfloor \}.
$$
Indeed for an interior disqualified low index $i$, the entire interval from $i-d$ through $i-a$ must be high. The first endpoint alone costs one distinct high input per disqualification. Alternatively charge to the maximal run of high inputs containing this interval. It has at least $d-a+1$ members. If it ends at $j$, the low index lies between $j+1$ and $j+a$, so each such run costs at most $a$ disqualifications.

For $V_0\ge cn$, fixed $c>0$ and $H\le n^A$ with fixed $A$, take $d=\lceil4a/c\rceil$. Then $V=\Theta(n)$ inputs qualify with logarithmic window lengths. For any $m\to\infty$ coprime to six the maximum number of blind positions in a length-$\ell$ trace satisfies $B\le1+\ell/\log_3 m=o(\log n)$. In fact with $z_i=2x_i+1$ the recurrence $2z_{i+1}=3^{x_i\bmod 2}z_i+1$ gives $2^jz_{i+j}=3^S z_i+C_j$ with $0<C_j\le3^j-2^j$ for $j>0$, by induction. Two blind positions imply $m\mid C_j$. The trace fixes each parity except at these blind positions, so $r_w\le2^B$.

For those selected inputs, the exact aggregate and single-product costs both equal $(3/2+o(1))\log n$, even for a modulus growing as slowly as desired. The same leading lower bound holds for a sequence of approximations with vanishing relative error and $b/q\to0$. Indeed in Section 3 take $\tau\to0$ with $\epsilon/\tau\to0$. Then $S_\delta\ge(1-\delta)V2^{-B/3}$ and $\log J=o(\log n)$. The exact constructions still give upper bounds. This conclusion concerns growing observation tensors and does not invoke a tensor-power assumption.

The low-visit hypothesis remains open for a hypothetical escaping trajectory. More fundamentally, the three-observation construction with two fully identifying labels has exactly the same costs as an arbitrary table with the same multiplicities. To see additional arithmetic one must constrain the allowed maps, preserve correlations across observations, or use a different tensor before allowing arbitrary local coordinate changes. The argument gives no contradiction for a hypothetical orbit. No novelty or Lean verification is claimed for these results.

## 6. Reproduction

Run [tensor_normal_form.py](../experiments/tensor_normal_form.py) with Python 3 and assertions enabled. Executed checks covered all 7,337 nonempty integer partitions of sizes through 24 for the chunk maps, 6,057 nonvacuous simulated row-energy trims, 3,256 diagonal entries constructed from progression-free sets, and 584 tensor types. For seeds 1 through 5,000, the script checked 55,154 eligibility bounds, 3,414 strictly positive, and both injections on 504,380 eligible rows with overlap. These checks concern the finite structures. They do not validate the spectral theorem or the limiting estimates.
