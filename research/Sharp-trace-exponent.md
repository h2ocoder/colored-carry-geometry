# Sharp growth exponent for a complete modular trace

15 December 2026. Paper proof for the shortened map. Read with [elementary bounds and sharp examples](Trace-injectivity.md), [finite Lean lemmas](../lean/ColoredCarry/TraceRecovery.lean), and the [two- and three-dimensional arithmetic checks](../experiments/trace_subspace.py).

## 1. Statement

Write $T(x)=(3^a x+a)/2$ with $a=x\bmod 2$. Fix $H\ge2$, $\ell=\lceil\log_2 H\rceil$, and positive starts $x,y\le H$. Suppose the traces $(T^j x\bmod m)_{0\le j\le\ell}$ and $(T^j y\bmod m)_{0\le j\le\ell}$ coincide, for an integer $m\ge5$ coprime to six. Assume **different synchronized outputs** $T^\ell x\ne T^\ell y$. There is no cap on the intermediate states. Put
$$
p=\log_3 2,\qquad \theta=\frac1{1+p}=\log_6 3=0.6131471927\ldots.
$$

**Theorem.** One has $m=O(H^\theta)$ with an absolute implied constant. For infinitely many $H$ there are such pairs with $m\asymp H^\theta$. Thus $\theta$ is the optimal uniform power exponent, allowing composite moduli and pairs of independent starts. The lower example supplies a subsequence of heights. It does not give a prime-only lower bound or require both starts to be on the same orbit.

More precisely, count parity disagreements among the $\ell$ steps. For any fixed $\epsilon>0$ the following bounds apply.

| Disagreements | Necessary modulus bound |
| --- | --- |
| Exactly one | $O(H^{1/(1+p)})$ |
| Exactly two | $O_\epsilon(H^{1/(3p)+\epsilon})$ |
| Three or more | $O_\epsilon(H^{2/(2+3p)+\epsilon})$ |

The last two exponents before $\epsilon$ are about $0.528321$ and $0.513770$. Thus at the largest possible power scale, **one disagreement** accounts for every collision for sufficiently large heights. The multiple-disagreement estimates use the Subspace Theorem. They do not give an effective height threshold or efficient decoder.

## 2. First disagreement and sharp construction

Write $x_i=T^ix$, $y_i=T^iy$. Let $t$ be the first disagreement. It exists since matching all $\ell$ parities would give $2^\ell\mid x-y$. The common prefix and initial residue give $m2^t\mid x-y$, so $2^t<H/m$. At every disagreement, subtraction of the two doubled updates shows $m\mid 2x_i+1,2y_i+1$.

If there is only one disagreement then $m2^{\ell-t-1}$ divides the nonzero difference at $t+1$. The state bound $x_j+1,y_j+1\le(3/2)^j(H+1)$ gives
$$
 m2^\ell < 3^{t+1}(H+1)\le3(H+1)(H/m)^{1/p}.
$$
This yields the first line. The infinite construction in [Section 5 of the elementary note](Trace-injectivity.md#5-the-one-mismatch-exponent-is-sharp-on-arbitrary-positive-starts) proves sharpness. For example $559$ and $427$ at $H=1024$ share all eleven residues modulo $11$, and their outputs differ. Their common trace is $(9,3,5,8,7,9,3,7,0,6,4)$ and the outputs are $3590$ and $917$.

## 3. Two independent dyadic constraints

Now suppose there are at least two disagreements. Name the first two $t,t+d$. Write $b$ for the distance from the second to the third, or to time $\ell$ if there is no third. Thus $d,b\ge1$. Orient the first disagreement with $x_t$ odd. Let $s_0$ count ones strictly before $t$ and $s$ those strictly between the disagreements. Set
$$
 a=(2x_t+1)/m,\quad c=(2y_t+1)/m,\quad A=3^s.
$$
Both $a,c$ are odd positive integers. The common prefix gives $3^{s_0}\mid a-c$ because $2^t(a-c)=2\cdot 3^{s_0}(x-y)/m$. Also
$$
 a,c\ll\frac{3^{s_0}H}{m2^t}.
\tag{1}
$$
Indeed the ordinary length-$t$ affine carry is at most $3^{s_0}2^t$ by summing its geometric weights, and $2^t<H/m$.

With $z=2x+1$ the exact step becomes $2z'=3^{x\bmod2}z+1$. The two trajectories have the same additive carry between these disagreements, because it does not depend on the first bit. Write it as
$$
 C=\sum_{i=0}^{d-1}2^i3^{\#\{\text{ones strictly after }i\text{ in this block}\}},
 \quad 0<C\le3^d-2^d,\quad C<2^{d-s+1}3^s.
$$
The second bound follows by putting the $s$ interior ones last, maximizing every suffix count. Since the endpoints are blind, $R=C/m$ is an odd positive integer. In particular $d>\log_3 m$. With a third disagreement one also has $b>\log_3 m$.

Consider **integer coordinates** $(U,V,R)=(Aa,Ac,R)$ and the fixed linear forms
$$
 F=3U+R=2^d(2x_{t+d}+1)/m,\qquad
 G=V+R=2^d(2y_{t+d}+1)/m .
$$
Both have exact dyadic valuation $d$. At the second disagreement use $D=3F-G$ if $x_{t+d}$ is odd and $D=3G-F$ otherwise. The nonzero difference after that disagreement is divisible by $m2^{b-1}$ by the subsequent common parities and the trace. Thus $2^{d+b+1}\mid D$.

## 4. Two applications of the Subspace Theorem

The external input is Schlickewei's Subspace Theorem as stated by J.-H. Evertse, [On sums of S-units and linear recurrences](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=8), *Compositio Math.* 53 (1984), Theorem 4, p. 231, (17). For fixed independent rational linear forms at each of $\infty,2,3$, a product of the local absolute values smaller than a fixed negative power of the sup norm of the integer vector confines those vectors to finitely many proper rational subspaces. We use $|p|_p=1/p$. The lists may differ between places. We work by contradiction along an unbounded sequence of heights, fixing the orientation of the second disagreement by a subsequence.

Take the three lists of forms
$$
\begin{array}{c|ccc}
 \infty & U & V & R\\
 3 & U & U-V & R\\
 2 & F & D & R .
\end{array}
$$
Each list is linearly independent. Denote the product of the nine local absolute values by $\Pi$. The two factors of $A$ at infinity cancel against their ternary norms. The difference at 3 gains $3^{-s_0}$. Using (1), $C<3^d$ and the dyadic bounds gives
$$
 \Pi\ll\frac{H^2}{m^3}\frac{3^{s_0}}{4^t}
           \left(\frac34\right)^d2^{-b}
 \le \frac{O(H^2)}{m^3}\left(\frac34\right)^{t+d}2^{-b}.
\tag{2}
$$

* If there are exactly two disagreements, $t+d+b=\ell$. Hence $\Pi\ll H^{1/p}/m^3$, since $2+\log_2(3/4)=1/p$.
* If there are at least three, use $d,b>\log_3 m$. This yields $\Pi\ll H^2/m^{2+3p}$, since $p\log_2(4/3)=2p-1$.

If the respective asserted exponent plus any fixed positive $\epsilon$ were exceeded infinitely often, (2) would save a fixed power of $H$. All coordinates are polynomially bounded in $H$ because $t+d\le\ell$. The theorem therefore forces one fixed nonzero rational linear relation along a subsequence. Express it in the basis $F,G,R$ and clear denominators. Since $R$ is odd and $2^d$ divides $F,G$ with $d\to\infty$, the coefficient of $R$ must vanish. Thus $F:G=L:M$ for fixed coprime positive integers $L,M$. The nonmerger hypothesis gives $L\ne M$.

**Removing this exceptional line is essential.** Write
$$
 P=3a-c=(L-M)F/(AL),\qquad
 Q=Lc-3Ma=(M-L)R/A .
$$
These are nonzero integers. The identities follow from $MF=LG$ and $F-G=A(3a-c)$. In particular
$$
 v_2(P)=d+v_2(L-M),\qquad v_2(Q)=v_2(L-M),
$$
since $L,M$ are odd. The bounds are $|P|\ll 3^{s_0}H/(m2^t)$ and $|Q|\ll_{L,M} 2^{d-s}/m$. Apply the theorem again in dimension two, now with $(P,Q)$ as coordinates at infinity and 2, and $(P,a-c)$ at 3. The latter are independent fixed rational forms in $(P,Q)$, because the map $(a,c)\mapsto(P,Q)$ has determinant $3(L-M)\ne0$ and $(a,c)\mapsto(P,a-c)$ has determinant $-2$. The product is at most
$$
 |PQ|\,2^{-d}3^{-s_0}\ll_{L,M} \frac{H}{m^2 2^{t+s}}\le O_{L,M}(H/m^2).
$$
Both exponent thresholds are strictly larger than $1/2$, so this is again a power saving. A fixed rational ratio $P:Q$ is impossible since $v_2(P/Q)=d\to\infty$. This removes all the exceptional lines and proves the two multiple-disagreement estimates. Choosing $\epsilon$ small enough to leave both below $\theta$ yields the stated $O(H^\theta)$ bound with no exponent loss.

## 5. A simultaneous prime bound and longer traces

For fixed $\alpha>1/(3p)$ and sufficiently large $H$, every collision modulo $m\ge H^\alpha$ in a set of $V$ starts with pairwise distinct synchronized outputs has Hamming distance one in its future parity words. No three distinct binary words have pairwise distance one, so every fiber has size at most two. Across primes $q\ge H^\alpha$ a given pair can collide for only one prime since their product would exceed $H$ and divide the initial difference. Thus, with $M_q$ the number of labels,
$$
 \sum_{q\text{ prime},\ q\ge H^\alpha}(V-M_q)\le \tfrac12 V\log_2 V .
$$
In fact this counts edges in the induced binary hypercube on the $V$ parity words. Split the word set along the first coordinate, use induction within each part and bound the crossing edges by the smaller part. The binary entropy inequality $H_2(u)\ge 2\min(u,1-u)$ proves the displayed bound. The one-disagreement bounds also force $\log_3 m-O(1)\le t\le\log_2(H/m)$, giving the alternative upper bound $\frac V2\max(0,(1-(1+p)\alpha)\log_2 H+O(1))$.

The length matters. For any fixed $\alpha>0$ and $m\ge H^\alpha$, taking $\lceil5\log_2(H+1)\rceil$ steps already forces full recovery of starts with pairwise distinct synchronized outputs for large $H$, **even without any later cap**. Indeed consecutive conflicts are separated by more than $\log_3 m$ steps, so their number is bounded solely in terms of $\alpha$. [The mismatch theorem](Agreement-budget.md) for bounded mismatch count gives $N-rs_N\le\log_2(xy)+\epsilon N+O_{\alpha,\epsilon}(1)$ with $r=\log_2(3/2)$ and $s_N\le N$. This contradicts $N\ge5\log_2(H+1)$ for small fixed $\epsilon$ since $5(1-r)>2$. The separate [one-path estimate](Multi-conflict.md) is useful for bounding blind visits without having a second path.

## 6. What it gives the tensor construction

On any collection of distinct starts $\le H$ with distinct synchronized outputs after $\ell$ steps, a modulus above a constant times $H^\theta$ gives singleton trace fibers. This includes distinct rotations of a primitive cycle or starts on a nonrepeating positive orbit. If both parity labels in [the original construction](Arithmetic-tensor-observations.md) are injective, its tensor is exactly the size-$V$ shared diagonal up to coordinate relabelling, with planar value $(3/2)\log_2 V$. This conclusion does not require any conjecture on prime distribution. It does not force sparse modular behavior, nor does it exclude a cycle or an escaping path.

The executed tests covered 4,563 nonmerging pairs with at least two disagreements, including 565 cases with $b=1$ and examples of both second orientations. A sign error in the initial draft of the exceptional-line identity was caught by the tests and corrected to $AQ=(M-L)R$. The [finite script](../experiments/trace_subspace.py) verifies both sets of coordinates, valuations, product inequalities, and the final collision example using integer arithmetic. These computations do not check the asymptotic Subspace Theorem steps. No priority is claimed.