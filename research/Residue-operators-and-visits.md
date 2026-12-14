# What can a starting number rule out?

14 December 2026. The map is the shortened $T$, with $(3n+1)/2$ on odd inputs. The colored version is the manuscript's map $F$ on $a+b\omega$. Throughout, a visit includes time zero. The past is encoded by a deterministic pushforward. A separate average over the unobserved input digits gives a contracting operator. A zero probability can certify an exclusion for all lifts. A positive probability alone cannot certify a visit for the chosen integer.

[Open the offline explorer](../experiments/visit_explorer.html) by saving the HTML locally. Its two example starts share a residue modulo 9. The step cap controls the single trajectory, and the histogram always compares six-step paths.

## 1. One trajectory

Write $L\delta_x=\delta_{T(x)}$, extended linearly to finitely supported signed measures. In total variation two point masses stay at distance one up to their first synchronous merger, when their distance becomes zero. They need never merge (start at 1 and 2). Thus $L$ has no strict global contraction. It does identify whole branches.

* After an odd input the output is $2\bmod 3$. Halving preserves nondivisibility by 3. Thus the **only** multiples of 3 visited from $n>0$ are those in $n,n/2,\ldots,n/2^{v_2(n)}$. In the colored case use $a+b\bmod3$. Each nonzero correction has coordinate sum $1\bmod3$ and each zero branch divides by 2. The forbidden ideal is $(1-\omega)$.
* Suppose $L^k\delta_u=L^k\delta_v=\delta_z$, with $u\ne v$ and $z$ nonperiodic (never returns to itself). No orbit can visit both $u$ and $v$. Otherwise the two times, shifted by $k$, give two visits to $z$. For instance $T(5)=T(16)=8$, and $8,4,2,1,2,\ldots$ never returns to 8. Visiting 5 excludes 16 and **every ancestor** of 16. The nonreturn condition matters since $T(1)=T(4)=2$ and the orbit of 4 visits both.
* The starts 27 and 423 coincide modulo 9. The first reaches 5 at step 66 and the second reaches 16 at step 19. Their incompatible choices are invisible to the residue alone.

### Rank as an occupancy certificate

For finite candidate set $S$ the rank of the columns $L^k\delta_x$, $x\in S$, equals $|T^k(S)|$. Every single orbit $\mathcal O$ satisfies
$$
 |\mathcal O\cap S|\le k+|T^k(S)|.
$$
Until the first repeat, all states are distinct. Drop at most the last $k$ states from this segment, then shift every surviving visit by $k$. The resulting states are still distinct. On a nonrepeating orbit no drop is needed. This is the linear-operator version of the shift principle in [the earlier entropy argument](Shift-counts-and-periods.md). Comparing two starting residues statistically is unnecessary here.

For $S=[1,10^6]$ the image has 19 points at $k=274$, giving 293. The **sharp finite answer is 224**. A dynamic program verifies convergence of every input in this box and counts distinct visits, including re-entry after excursions. Set $c(1)=c(2)=2$. Before first entry into that cycle, $c(x)=\mathbf1_S(x)+c(Tx)$, since a path known to reach the cycle cannot repeat beforehand. The maximum over the box is 224, attained at 869889. For a start outside the box use its first visit as the starting point of the entire remaining computation. This proves a statement for **all positive starts**, without assuming convergence outside the box. It does not specify which 224 values are possible from a given seed.

An independent C++ loop used no cache, tracked every integer until first reaching 1, guarded the arithmetic and recomputed the rank. It found one maximizing start, maximum first time to 1 of 329, and overall peak 28495741760. The rank calculation alone does not prove sharpness. All these numbers refer to shortened steps. They are finite certificates, separate from the analytic bounds for growing boxes.

## 2. The average that forgets the start

Fix $M=3^m$, $m\ge1$, and $h=2^{-1}\bmod M$. If only the ternary residue $x$ is observed, choose the missing dyadic residue uniformly to precision $k$ by the Chinese remainder theorem. Equivalently, take one representative of every compatible class modulo $M2^k$. By the affine realization lemma, each length-$k$ word occurs exactly once in these scalar or colored ensembles. No law for the successive digits of a fixed positive integer is postulated.

For the scalar map write
$$
 (Pf)(x)=\tfrac12[f(hx)+f(h(3x+1))].
$$
In the colored case use the mean over the zero branch and the three branches with corrections $(1,0),(0,1),(-1,-1)$. On functions of a linear observation $w=ua+vb$ the resulting operator closes on $w$ with projected corrections $c=u,v,-u-v$, counting multiplicities. Write $B=2$ or $4$, $A=BP$, and $D_m=2\cdot3^{m-1}$.

**Block identity.** If every projected correction is a unit modulo 3, then
$$
 (A^{D_m} f)(x)-(A^{D_m} f)(y)=f(x)-f(y).
$$
More precisely, **fix any nonempty ordered list of nonzero branch labels** of length at most $D_m$. Sum over placements of those labels among the $D_m$ slots, using the zero branch in the other slots. The resulting endpoint counts do not depend on the starting residue. Only the all-zero path carries the input dependence of the unconditioned sum.

**Proof.** Write $U f(x)=f(hx)$ and $V=A-U$. One can attach a formal noncommuting variable to each nonzero label, multiplying the suffix polynomial on the left at each use of its branch. Functions can then take values in the real vector space of these formal polynomials. Constant functions of $x$ remain constant under all the operators. Work modulo such constants. The argument uses only additivity, so applies simultaneously to all coefficients.

The order of 2 modulo $3^m$ is $D_m$. Indeed $2^2=1+3$, and cubing $1+3^j q$ for $j\ge1$ and $3\nmid q$ increases the valuation of its difference from 1 by exactly one. This gives the order by induction since it must be a multiple of the preceding order. The inverse $h$ has the same order. Modulo 3 the nonzero branches are constant and $U^2=I$, proving the base case.

Suppose the result holds at $3^{m-1}=N$, let $d=D_{m-1}$ and $R=A^d-U^d$. Every term in $R$ contains at least one multiplier 3, so maps functions to level $N$. On this lower level $A^d=U^d=I$ modulo constants. Expand three blocks, obtaining
$$
 A^{3d}f=U^{3d}f+R(f+U^df+U^{2d}f)\quad\bmod\text{constants}.
$$
Here $U^{3d}=I$. At every unit $x$, the three arguments $x,h^d x,h^{2d}x$ are the three lifts of $x\bmod N$, since $h^d=1+Nq$ with $3\nmid q$. Their sum of values depends only on $x\bmod N$. The operator $R$ only evaluates its input on units because each path contains a nonzero branch. Replace the argument of $R$ everywhere by the lower-level function $f(x)+f(x+N)+f(x+2N)$. The result is constant. Reading each nonempty monomial coefficient proves the assertion. This also gives the scalar refinement by exact odd count.

Consequently for signed measures $\nu$ of total mass zero we have $(P^*)^{D_m}\nu=B^{-D_m}\nu$. For probability rows,
$$
 P^{D_m}(x,\cdot)=B^{-D_m}\delta_x+(1-B^{-D_m})\pi_m.
$$
Here $\pi_m$ denotes the common law conditioned on at least one nonzero step. It is the unique stationary law for the block, hence also for $P$ by commutation. In particular correlations of two centered observables of the stationary chain at lag $rD_m$ equal $B^{-rD_m}$ times their initial covariance. This is an exact finite-ensemble statement.

**Prior literature.** For the scalar law the geometric waiting times in [Tao, §1.4, Lemma 1.12 and Remark 1.13](https://arxiv.org/pdf/1909.03562) give the same stationary measure. Indeed if $E_*,O_*$ are pushforwards for the even and odd branches, stationarity implies $\pi=\sum_{a\ge1}2^{-a}E_*^{a-1}O_*\pi$, the mixture of $(3x+1)/2^a$. At modulus 9 our common counts are exactly Tao's $(0,8,16,0,11,4,0,2,22)$ divided by 63. The full row adds one count at the initial residue and divides by 64. Tao's fine-scale mixing result concerns a different asymptotic regime. No priority is claimed for these identities or the transfer-operator viewpoint.

## 3. Which color observations lose information?

Call a row $(u,v)$ primitive at 3 when at least one coefficient is a unit. For $m\ge2$ the exact block identity holds for all projected starts **iff** $u\equiv v\not\equiv0\bmod3$. Sufficiency follows above. This includes $a+b$, $2a-b$ and $2b-a$. In contrast, observing just $a$ allows a nonzero color to have zero projected correction.

For necessity reduce to modulus 9. Exactly one correction $c$ is divisible by 3 for any failing primitive row. Write
$f_j(x)=3\mathbf1_{3^j\mid x}-\mathbf1_{3^{j-1}\mid x}$.
For $D$ a multiple of 6, terms of $A^D f_2$ with at least two nonzero branches are constant. A single nonzero branch contributes $f_2(3x+2^i c)$ at position $i$. Unit corrections give zero, while the exceptional correction contributes in total $D f_1(x)$ if $9\mid c$ and $-D f_1(x)/2$ otherwise. In the latter case the two shifts of $f_1$ by $1,-1$ sum to $-f_1$. Neither total is constant. Use $D=D_m$ to disprove the identity at every higher precision. This is a test of linear observations, not a classification of arbitrary nonlinear partitions.

**Sharp size of the residual dependence.** For the full colored walk and fixed $m$, the maximum total variation distance between two time-$k$ rows is
$$
 \Theta_m((1+k)^{m-1}4^{-k}).
$$
Couple by the same labels. After $m$ nonzero labels both states agree modulo $3^m$, giving the upper bound $4^{-k}\sum_{s<m}\binom{k}{s}3^s$. This coupling also describes a pathwise fact whenever the two label sequences actually agree.

For the lower bound take the first coordinate and $D=D_m$. Put $J=A^D-I$. On functions modulo constants, $J$ lowers ternary precision by one level since the zero path cancels and the others contain a factor 3. For $2\le j\le m$,
$$
 J f_j=D f_{j-1}\pmod{\text{functions of }x\bmod 3^{j-2}} .
$$
Indeed the exactly-one terms with unit correction vanish, the zero correction gives $D f_j(3x)$, and two or more nonzero branches cost two levels. Thus $J^{m-1} f_m=D^{m-1} f_1$ modulo constants and $J^m f_m$ is constant. At time $rD$ expand $(I+J)^r$. The contrast of $f_m$ between 0 and 1 has leading term $3D^{m-1}\binom r{m-1}$ before normalization. This gives the lower bound at block times and hence all times by monotonicity of the maximum row distance. At $m=1$ the zero path alone retains the contrast. This analysis distinguishes exact cancellation from the simpler common-path bound.

## 4. A limit on every fixed congruence test

Fix **any** integer modulus $M=2^a3^m q$, $\gcd(q,6)=1$, and any starting class modulo $M$. For every sufficiently large prescribed time, **each target residue that is a unit at 3 if $m>0$ is attainable by some lift of the starting class**. This holds on positive scalar integers and on the colored lattice, with the unit condition $a'+b'\not\equiv0\bmod3$ for target coordinates. The lift may depend on target and time. When $m=0$ there is no unit restriction.

* First control the $3^m$ component by a suffix. Working backwards from a unit $y$, choose $t=1$ or 2 and a color $c$ so that $2^t y=c\bmod3$. The six colored units modulo 3 are exactly the two signs of the three colors. For scalar $c=1$ the two choices of parity suffice. The previous state is $z=(2^t y-c)/3$ at precision one lower. If $z$ is not a unit, replacing $t$ by $t+2$ changes $z$ to $4z+c$, now a unit. Repeat $m$ times. In forward order the suffix has one nonzero step followed by $t-1$ halvings per piece. It reaches the target from every ternary input because the initial multiplier contains $3^m$. Its length is at most $4m-2$ for $m>0$ since the last reverse step need not preserve a unit. Use the empty suffix for $m=0$.
* Modulo $q$ all branches are affine permutations. Their semigroup contains their inverses by finiteness. The composition $(E O_c)(O_c E)^{-1}$ is translation by $-c/4$, where juxtaposition denotes composition and $E:x\mapsto x/2$, $O_c:x\mapsto(3x+c)/2$. These generate all translations. One can reach $-c$ for a fixed color, wait there using the self-loop $O_c$, then reach the required preimage under the chosen suffix. This realizes every sufficiently large length, uniformly by finiteness.
* The starting dyadic residue fixes the first $a$ symbols. Insert the controllable portion above after them. Append a further $a$ symbols **as constraints on the future** of the endpoint to prescribe its dyadic residue. The finite coding bijection and CRT realize all constraints at once. An integer representative can be made positive. If the start is nonunit at 3 the all-zero word may also leave a nonunit target, but once any nonzero step has occurred only units are possible.

For pure ternary precision on the scalar axis, at time $D_m$ one odd step already covers every unit exactly once as its position varies, because the endpoints are $3x+2^i\bmod3^m$. These support statements explain why even precise mixing does not give a seed-specific proof of convergence. Every finite list of congruences is covered by taking its least common multiple. Actual height, a nonperiodic common image, or further information about the particular seed is a different constraint.

## 5. Verification and reproduction

The [Lean module](../lean/ColoredCarry/ResidueOperator.lean) proves the scalar weighted difference identity for integer observables and weights, the inverse-of-two formula, the no-multiple-of-three rule after an odd input, and incompatibility at a nonreturning common image. It uses zero-based level $m-1$. The colored statements, CRT interpretation, rank proof, source comparisons and numerical experiments are outside Lean.

~~~sh
python3 experiments/residue_operator.py
python3 experiments/visit_exclusions.py
python3 experiments/visit_exclusions.py 27 16 32 41 54 --steps 1
g++ -O2 -std=c++17 experiments/check_visit_box.cpp -o /tmp/verify-visits
/tmp/verify-visits
~~~

[Residue record](../experiments/residue_operator_results.json) and [visit record](../experiments/visit_exclusions_results.json). The direct CRT experiment used 576 scalar and 331,776 colored starts. All 72 primitive linear rows modulo 9 were tested on the pair 0,1. Eighteen passed and 54 failed. The ordered-label tests cover all projected lists at levels one and two, lengths through four at level three. The finite differences were checked through modulus 243. For every starting class, 245,760 scalar lifts in total at modulus 60 and 589,824 colored lifts in total at modulus 12 covered every unit target at times 12 and 6 respectively. The query tests compare 120,000 outcomes to full small trajectories. With a cutoff, missing targets are reported as unresolved unless a certificate applies.
