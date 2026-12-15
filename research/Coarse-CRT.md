# Coarse CRT observations and joint support

15 December 2026. The [normal form](Tensor-normal-form.md) shows what the tensor with two fully identifying labels forgets. Here each of three residue labels can repeat. The joint pattern can determine different diagonal capacities even on two selections from the same Collatz path with identical marginal multiplicities. This is a paper analysis, with [integer checks](../experiments/coarse_crt.py). All logarithms are binary.

## 1. Three labels of an input

Choose pairwise coprime moduli $A,B,C\ge2$, for instance $A=2^a$, $B=3^b$ and $C=m$ coprime to six. Put $P=ABC$ and $D=\max(A,B,C)$. Let $I\subset[1,H]$ consist of $V>0$ distinct positive integers, with
$$
 H\le P/D=\min(AB,AC,BC).
$$
Take the support and tensor
$$
 E=\{(x\bmod A,x\bmod B,x\bmod C): x\in I\},
 \qquad T_E=\sum_{(i,j,k)\in E}e_i\otimes e_j\otimes e_k.
$$
Every pair of labels identifies the input by CRT, since two inputs have difference of magnitude less than each pair product. Thus any two different triples share at most one coordinate. For actual shortened Collatz paths, the $A$ label is equivalent to the next $a$ parity bits, the $B$ label is computed from any preceding block with at least $b$ odd steps by the affine carry formula, and the $C$ label is the present residue. If only present states are used no window assumption is needed. The set $I$ may also be filtered by a condition on other observations.

A diagonal of size $R$ is a set of $R$ triples with all labels distinct at each site and no other support triples among the selected coordinate sets. This is also called an induced matching. Keeping just these coordinates and relabelling gives the standard diagonal $D_{ABC}(R)$ by local projections. The **subrank** allows arbitrary local linear maps instead of just these projections. A diagonal witness is a lower bound for subrank over every field.

## 2. Reduction to a fixed sum on a bounded number of cells

For $m=A,B,C$ replace the residue of $x$ by
$$
 i_m=(x-1)(P/m)^{-1}\bmod m\in[0,m),\qquad
 U_m=\lfloor D i_m/m\rfloor.
$$
These coordinate changes are injective on each alphabet. Write $U,V',W$ for the three integers. By CRT,
$$
 \sum_m i_m/m=t+(x-1)/P
$$
for an integer $t$. At least one term has denominator $D$, so at most two nonzero fractional parts are lost after multiplying by $D$ and taking separate floors. Also $0\le D(x-1)/P<1$. Consequently
$$
 U+V'+W\in\{Dt-1,Dt\}.
$$
At each vertex partition the integer labels $u$ by $(\lfloor4u/D\rfloor,u\bmod2)$. For any triple of cells the sum varies by less than $3D/4$. If $D\ge4$, candidates arising from different $t$ are separated by at least $D-1\ge3D/4$, and parity distinguishes the two remaining possibilities. For $D<4$ the cells are singletons. Thus within each of at most $8^3=512$ products of cells, every surviving triple has the **same integer sum**. Restricting to a product of cells is an induced restriction, since its test is separate at each site. One such product retains at least $V/512$ edges.

A support with injective integer labels whose sum is fixed on the support is called tight. The bounded decomposition above yields tight pieces. Different cells can share labels at one or two sites, so the decomposition is generally not a tensor direct sum.

## 3. A finite lower bound using actual degrees

Write $\Delta$ for the largest number of selected triples incident to any one label at any site. There is an absolute $c>0$ such that $T_E$ admits an induced diagonal of size at least
$$
 \frac V\Delta\,2^{-c\sqrt{\log(2\Delta)}}.
$$
In particular the denominator measures realized multiplicities, independently of unused alphabet sizes. This also holds after restricting to any product of subsets of the three alphabets and recomputing the parameters. Deleting arbitrary edges without paying for the additional triples that might survive a projection is not a valid restriction.

**Proof.** First work in the largest product of cells, of fixed sum $h$. Set $Q=\max(8,2\Delta)$. Choose $S\subset[0,Q/3)$ of integers without nonconstant three-term progressions and of size at least $Q\,2^{-O(\sqrt{\log(2Q)})}$. This follows from [Behrend's sphere construction](https://doi.org/10.1073/pnas.32.12.331), recalled in Section 2 of the [normal form](Tensor-normal-form.md).

Take independent uniform $\lambda,\alpha,\beta$ in $\mathbb R/\mathbb Z$. Assign the hashes
$$
 a=\lambda U+\alpha,\qquad b=\lambda V'+\beta,\qquad
 c'=\lambda(h-W)+\alpha+\beta\pmod1 .
$$
For each edge $a+b=c'$ on the circle. Retain $A,B$ labels within distance $1/(16Q)$ of $s/Q$ for some $s\in S$ and $C$ labels within $1/(8Q)$ of $2s/Q$. On a surviving triple the three centers satisfy $s_A+s_B=2s_C$ modulo $Q$, since the rounding error after scaling by $Q$ is less than one. The chosen range makes this ordinary integer equality. All three center indices are therefore equal. Conversely the two input hashes near the same center force the correct third hash. Given $\lambda$, the two input hashes for one fixed edge are independent uniform by the shifts. Its survival probability is exactly $|S|/(64Q^2)$, and $\lambda$ remains uniform conditional on survival.

Given survival of one edge, any other surviving edge sharing a label must use the same center. At least one of the two input labels differs. Thus $\|\lambda d\|_{\mathbb R/\mathbb Z}\le1/(8Q)$ for some fixed nonzero integer difference $d$ specific to this pair of edges. The probability is at most $1/(4Q)$ because multiplication by $d$ preserves uniform measure on the circle. At most $3(\Delta-1)$ edges share any label of the first, so conditional probability of isolation is at least $1-3(\Delta-1)/(4Q)\ge5/8$. No independent-neighbor assumption is needed.

Take expectation over the surviving isolated edges. Their vertices support exactly these edges, since any extra triple on the vertices would also have survived and would meet an isolated edge. This proves the bound after absorbing constants. For vector labels with a fixed vector sum the argument is unchanged, using a dot product with a vector of independent uniform phases. For a nonzero integer difference vector, condition on all but one coordinate with nonzero coefficient.

An induced size $R$ in the unit triangle gives spectral value at least $\frac32\log R$ by the planar theorem in [Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026). The [two-error bound](Arithmetic-tensor-observations.md) then applies if the restricted real error is controlled in units of $\sqrt R$. The combinatorial diagonal construction itself needs no external tensor theorem.

## 4. Entropy and forbidden support

For an arbitrary nonempty finite support $F$ define
$$
 \mu(F)=\max_{\pi\ \mathrm{on}\ F}\ \min_{j=A,B,C} H_1(\pi_j),
$$
where $\pi_j$ is the marginal at site $j$ and $H_1$ is Shannon entropy. Write $Q_N(F)$ for the subrank of $T_F^{\otimes N}$. The limit of $N^{-1}\log Q_N$ exists by supermultiplicativity and the elementary dimension bound. Tensor powers here mean independent copies of a fixed array, with no assumption of time independence.

For all $F$ the limit is at most $\mu(F)$, and for tight supports equality holds. The latter is Strassen's tight three-tensor theorem, see [Christandl, Vrana and Zuiddam, Theorem 1.1.31 and Corollary 3.5.2](https://arxiv.org/pdf/1609.07476). Here is a direct argument for the needed case.

For the upper bound, divide all $N$-edge strings into their joint types, meaning the coordinatewise counts of each edge divided by $N$. There are at most $(N+1)^{|F|}$ types. Each type $\pi$ is a sum of at most $2^{N\min_j H_1(\pi_j)}$ slices by grouping along its smallest marginal type class. A slice consists of a vector at one site times a matrix on the other two sites. The count follows from the multinomial bound. Slice decompositions survive separate linear maps, and a diagonal of size $R$ requires at least $R$ slices. Indeed, given $r_A,r_B,r_C$ slices separated at the respective sites, contract at $A$ with a covector annihilating the $r_A$ first-site vectors and having at least $R-r_A$ nonzero coordinates. Such a covector exists by taking a coordinate projection of full rank on the annihilator and setting those projected coordinates to one. The resulting diagonal matrix has rank at least $R-r_A$ but at most $r_B+r_C$. This proves the upper bound including the polynomial type factor.

For a tight $F$, choose joint types approaching the maximizing $\pi$. Keep at each site exactly the entire corresponding marginal type class. The resulting coordinate restriction may also contain edges of other joint types. It is nonempty and invariant under simultaneous permutations of the $N$ positions. Thus at each site every retained label has equal positive degree. The number of edges divided by the maximum degree is exactly the smallest marginal class size, $2^{N\mu(F)-o(N)}$ by factorial estimates. The vector version of the previous hash applies because each coordinate has the specified sum. Its loss is $2^{O(\sqrt N)}$, proving the lower bound.

For the whole coarse CRT support $E$, even if it is not tight, the bound
$$
 \mu(E)-\log K\ \le\ \lim_N N^{-1}\log Q_N(E)\ \le\ \mu(E)
$$
holds for $K\le512$ nonempty products of cells from Section 2. To see the lower bound, choose maximizing $\pi$ and let $J$ record the product of cells containing a sampled triple. In the $N$ tensor positions prescribe a fixed list of products of cells with frequencies approaching the law of $J$. Within each group of positions having the same prescribed cells, choose the marginal type classes of joint types approximating the conditional law. Groups with zero limiting mass can be omitted. Simultaneous permutations within groups are transitive on each retained site's full label set. The same ratio of support size to maximum degree now equals $2^{N\min_j H_1(\pi_j\mid J)-o(N)}$. Every position has its own fixed sum. Vector hashing and $H_1(\pi_j\mid J)\ge H_1(\pi_j)-H_1(J)$ finish the proof. The bound can be weak for small alphabets.

A simple obstruction to large $\mu$ is a cover by subsets of labels at the three sites. If every edge meets one of $U_A,U_B,U_C$ then $\sum_j\pi_j(U_j)\ge1$ for every $\pi$. If $d_j$ labels occur at site $j$ and $\delta=\frac13\sum_j |U_j|/d_j<1/3$, this yields
$$
 \mu(F)\le\frac13\sum_j\log d_j-D_{\rm bin}(1/3\|\delta),
$$
where $D_{\rm bin}(x\|y)=x\log(x/y)+(1-x)\log((1-x)/(1-y))$. Indeed average the three divergences from uniform by sampling a uniform site and then its label. Group the resulting pairs by membership in their cover subset. The log-sum inequality bounds the divergence below by the binary divergence with first parameter at least $1/3$, which is increasing beyond $\delta$. Individual marginal constraints can improve this average estimate.

## 5. Two selections on the same actual path

The shortened path from 7 has distinct prefix
$$
 7,11,17,26,13,20,10,5,8,4,2,1.
$$
Use $A=8,B=9,C=7,H=56$. Two selections of five states are
$$
 I=(7,11,20,4,2),\qquad J=(11,17,20,10,2).
$$
Both have sorted positive multiplicities $(1,1,1,2)$ at $A$, $(1,1,3)$ at $B$ and $(1,1,1,2)$ at $C$. Thus their three cut ranks agree by pairwise injectivity.

* For $I$, the rows of $7,4,2$ give an induced diagonal of size three. The $B$ dimension is three, so the subrank is three and all powers have subrank $3^N$.
* For $J$, every row has either $B=2$ or $C=3$. This covers the tensor by two slices. The rows of $11,17$ give an induced diagonal of size two, proving exact subrank two. The different asymptotic capacity also follows without assuming slice rank is multiplicative. Either $\pi_B(2)\ge3/8$, which gives $H_1(\pi_B)\le h_2(3/8)+5/8$, or $\pi_C(3)>5/8$, which gives $H_1(\pi_C)\le h_2(3/8)+(3/8)\log 3$. Here $h_2$ denotes binary entropy, and the upper bounds distribute the remaining mass uniformly. Both are strictly less than $\log3$, so $\mu(E_J)<\log 3$.

This discriminates joint support at the level of subrank. It makes no claim that the planar functional itself differs or that a forced cover exists on all long trajectories. It also supplies no cycle exclusion. A useful next target is a cover or joint restriction forced by return conditions, with high occupancy still proved on the same support.

## 6. Checks

Run [coarse_crt.py](../experiments/coarse_crt.py) with Python 3 and assertions enabled. It verifies the actual path example, the strict entropy comparisons by integer powers, all three pair injections and fixed-sum cells on 102,998 rows across full and subsampled intervals, and 2,277 occupied cells. In 8,600 reproducible finite-grid hash trials, 31 edges survived and 19 were isolated. The script checks that each retained isolated set is induced in the original support. The discrete trials test the construction, not the continuous probability estimate or the asymptotic theorem. No Lean verification or novelty claim is made.

