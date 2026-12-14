# What a third observation can exclude on one Collatz path

14 December 2026. The full paper proofs are in [§13 of the manuscript](../paper/colored_carry_geometry.tex). The two Lean modules and finite experiments below have distinct scopes. Neither scalar Collatz problem is resolved.

## 1. An individual exclusion with no future observation

Use the shortened map $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. Consider the current value $z$ after **two earlier** 64-step blocks. Suppose the following facts about the past are known.

* At times $0,64,128$ the positive values $x,y,z$ are at most $2^{64}$. All inputs at times 0 through 127 are at least $2^{58}$. There is no upper cap between observations.
* The odd counts in the two blocks are 40 and 41.
* The earlier residues $x,y\bmod 2^{26}$ are $36080515,45280199$.

There are exactly six possible current values in the [finite calculation](../experiments/window_history_results.txt). Every one has a witnessed positive history. Requiring the current value to agree with $11442065482382244443$ gives the following counts.

| Information at the current row | Different values left |
|---|---:|
| None | 6 |
| Odd | 4 |
| $3\bmod 4$ | 2 |
| $3\bmod 8$ | 1 |

In particular $16775853020974260031$ is still possible after two bits. After three bits even the high 61 bits are determined within this family. Each observed bit is equivalently one bit of parity information by the dyadic coding bijection, with a change of labels. The test never reads a future state. Observing a specific current value also determines its future by the map, which is a different and immediate fact.

The reference history is
$$
 8780560539440286595 \longrightarrow 5786989679856511943
 \longrightarrow 11442065482382244443
$$
with 64 steps per arrow. It was found by testing $x=2^{62}+(11400714819323198485i\bmod (3\cdot 2^{62}))$ for $i$ increasing from 1, taking endpoints in $[2^{62},2^{64}]$ and minimum input at least $2^{58}$. The displayed witness is at $i=5943$. It was chosen for the height test, so this gives no frequency estimate.

### Why test different precisions?

A uniqueness certificate using three observations might get *all* its strength from the first two. That happens here. With the same counts and heights, retaining the low 30 bits of each earlier value already isolates the trajectory. The third observation adds no exclusion in that search. Lowering the earlier precision to 26 makes the contribution measurable. At 25 earlier bits the numbers of distinct current values agreeing on $j=0,\ldots,6$ bits are $12,7,3,2,2,2,1$. Some additional bits do nothing.

The [Lean certificate](../lean/ColoredCarry/WindowCertificate.lean) proves a different statement at 30 bits in all three rows. Those residues, the two counts and the height conditions above have a unique solution, and the displayed trajectory realizes it. The proof even gives uniqueness in two affine strips before any trajectory test. The six-to-one calculation at 26 bits is a finite computational certificate outside Lean.

### Exact enumeration and independent checks

Let $H=2^{64}$, $A=3^{40}$, $s=1408$, and denote the reference by $X,Y,Z$. A length-$J$ positive block with input floor $h$ and endpoint $v$ satisfies $3hC\le J2^Jv$ for its additive carry. This follows by induction using $C\mapsto C$ at an even step and $C\mapsto3C+2^j$ at an odd step. Thus $0\le Hy-Ax\le sH$ in the first block, and likewise for the second with exponent 41. The bound uses $64\cdot64/3<1408$. Lean proves this implication.

At earlier precision $b$, write $M=2^b$, $x=X+Mu$ and $y=Y+Mv$. Necessarily
$$
 (su,Au-Hv) \in [-sH/M,sH/M]^2.
$$
The vectors
$$
 (U,V)=(24401770624,137719707859),\quad
 (W,R)=(180026046464,-48352275248)
$$
belong to this lattice and have absolute determinant $sH$, the determinant of the generating basis $(s,A),(0,-H)$. For coefficients $i,j$ in the displayed short basis, Cramer's rule gives $|i|\le(W-R)/M$, $|j|\le(U+V)/M$. These bounds are inclusive. The [C++ search](../experiments/window_history.cpp) checks the basis and loops over the whole rectangle. It filters by $H/64\le x\le H$ and $0\le HY-AX-M(iV+jR)\le sH$. Then it verifies the actual orbit, including the intermediate floor. The fast path uses $T^{16}(r+2^{16}a)=T^{16}(r)+3^{s(r)}a$, and direct iteration checks every survivor. The optional direct pass also iterates every candidate.

Signed 128-bit arithmetic suffices. The two largest constant products $HY,AX$ are each below $2^{127}$. The search rectangle has $|i|\le6806,|j|\le4831$, $M\le2^{30}$, with each basis component below $2^{38}$ in magnitude. Both 64-step calls begin at most at $H$ and the intermediate products are bounded by $3(H+1)(3/2)^{64}+1<2^{105}$. The hard-coded first slope is $3^{40}$. The fast pass was also run with undefined behavior checking. The two passes gave identical output.

| Past bits per row | Candidate lattice points | Matched first block before floor test | Complete histories |
|---:|---:|---:|---:|
| 30 | 22,178 | 1 | 1 |
| 29 | 88,705 | 5 | 1 |
| 28 | 354,816 | 11 | 1 |
| 27 | 1,419,265 | 28 | 1 |
| 26 | 5,677,058 | 145 | 6 |
| 25 | 22,708,227 | 451 | 12 |

Independently [Python](../experiments/audit_history.py) computes the number of candidate points without the basis. Put $C_*=HY-AX$, $L=\lceil(C_*-sH)/M\rceil$, $U_*=\lfloor C_*/M\rfloor$. For each allowed $u$ sum
$$
 \lfloor(Au-L)/H\rfloor-\lfloor(Au-U_*-1)/H\rfloor
$$
by Euclidean floor summation. All six totals agree. Python directly checks each reported orbit and recomputes the successive candidate counts. This cross-check of the initial domain and survivors does not independently refilter the whole domain.

## 2. Why three prefixes can work at other heights

Use the signed numerator map $T_Q$ from [the paired-window note](Paired-windows.md), with fixed positive odd $Q$. Let $H=2^J$ and take three states $Y_i$ observed $J$ steps apart. Record the two odd counts $n,m$ and the first $B_i$ bits of each row. The immediate question is whether another history can end differently while giving the same observations.

**Paper theorem 13.1.** Assume all states from row zero through row two have magnitude at least $H^{1-4\cdot10^{-6}}$, and row $i$ has magnitude at most $H^{1+c_i}$ for $(c_0,c_1,c_2)=(4,20,80)\cdot10^{-6}$. For sufficiently large $J$ the answer is no whenever $B_1,B_2\ge .001J$ and $B_0+B_1+B_2\ge1.0005J$. In particular $B_i=\lceil .3335J\rceil$ works. Once earlier observations are fixed, **every** possible current state has at least $J-\lceil.3335J\rceil$ one-child levels in its depth-$J$ tree. Repeated histories with the same current state do not introduce a second child.

The external input is Schlickewei's Subspace Theorem as stated in [Evertse (1984), Theorem 4, p. 231, formula (17)](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=8). We checked the form of that inequality in the paper. This application needs **two** small real forms, so a two-term estimate by itself does not give the argument.

For the three differences $D_i$ between two competing histories the integral coordinates are
$$
 X_0=3^{n+m}D_0,\quad X_1=2^J3^m D_1,\quad X_2=2^{2J}D_2.
$$
At infinity take the first coordinate and both successive differences, at 2 and 3 the coordinates themselves. Each list has determinant one. The cancellation in the product gives
$$
 \prod_{v,j}|L_{v,j}(X)|_v\le |D_0| E^2 2^{-B_0-B_1-B_2},
 \qquad E=2^{.0001J}.
$$
The normalized carries are bounded by $E$ including over a double block. See §13 for the signed estimate. The right side is at most $2^{1-.000296J}$. The max norm is at most $2^{6J}$ for large $J$. Formula (17) with exponent $10^{-5}$ therefore confines all putative exceptions to finitely many proper rational subspaces, with no primitive-vector hypothesis.

**Exceptional subspaces matter.** For a fixed nonzero integral relation take its last nonzero coefficient $a_i$. Distinct last states make all $D_i$ nonzero, so $i=1$ or $2$. After removing any common power of three, $3^{s_i}\mid a_i D_i$ with $s_i=n$ or $m$ respectively. Since $2^{B_i}\mid D_i$, this forces
$$
 2^{B_i}\le |a_i||D_i|/3^{s_i}\le 2|a_i|(H^{c_{i-1}}+Q),
$$
which is impossible for large $J$. This is why an unrestricted total prefix budget without the later precision hypotheses has not been asserted. The [finite Lean module](../lean/ColoredCarry/ThreeWindows.lean) proves the two real difference identities, the coefficient obstruction with explicit inequalities, and the three-factor mass bound given injectivity. The Subspace Theorem application and the asymptotic thresholds remain outside Lean.

### Effective finite range under separate assumptions

For $Q=1$, let the three endpoints be in $[H/4,H]$, with all inputs at least $H/64$. These are different height conditions from Theorem 13.1. As above the normalized carries are at most $s=22J$. Thus $H/4-22J\le 3^n,3^m\le4H$. If all three pairs of observations agree on $B$ bits, put $D_i=2^B k_i$. The lattice vector
$$
 (s k_0,3^n k_0-H k_1,3^m k_1-H k_2)
$$
has squared norm at most $3(sH/2^B)^2$. The [integer lattice check](../experiments/three_window_lattice.py) uses reduction only to find a basis. It checks membership and absolute determinant $sH^2$ and requires each squared Gram--Schmidt length to exceed that bound. Indeed, project away the vectors before the last nonzero integral coefficient. With row vectors $a,b,c$ the squared lengths are successive ratios from $1,\|a\|^2,\|a\times b\|^2,\det(a,b,c)^2$. All comparisons are integral.

Across all 6,577 exponent pairs with their scales, $32\le J\le1024$, a common precision $\lceil J/3\rceil+14$ always sufficed. The [output](../experiments/three_window_lattice_results.json) gives the worst extra bits by range. For $J\ge64$ in the scan, even the individual certified precisions were all below $J/2$. This is neither a test of the full asymptotic counting theorem nor an effective bridge to its unknown threshold.

**Finite failure.** At $J=13$, the two triples $(5385,4315,3458)$ and $(6185,4955,3970)$ have the same counts $(8,8)$ and residues $(9,27,2)$ modulo 32. The five-bit rule fails on this finite box. The computations do not contradict Theorem 13.1.

## 3. What remains after paying for every observation

The conditional result charges information. Three prefixes of length $.3335J$ already cost slightly more than $J$ raw bits. A pointwise contraction cannot be inferred by treating either previous prefix as free in a count over all states.

**Paper theorem 13.3.** Put $\alpha=H_2(\log_3 2)$, $\beta_3=\alpha-10^{-6}$ and $J=\lceil\log_2 H\rceil$. For every $k\ge20J$, the common image of the box at ordinary step $k$ has size $O_Q(H^{\alpha-1.2\cdot10^{-6}})$ and its image at visit $k$ has size $O_Q(H^{\beta_3})$. This improves the previous $8\,000\,000J$ cutoff and $\alpha-10^{-8}$ exponent. In particular all distinct visits by any one orbit, including arbitrary excursions and any starting height, number $O_Q(H^{\beta_3})$. The same holds for the union of periodic states. All constants are ineffective.

Here is where a strict saving enters. The full inequalities and removal of height restrictions are in the manuscript.

1. Group by the last $.68J$ incoming bits and the following two full counts. After charging light words, a pair in the same group has $3^\ell\mid D_0$ with $3^\ell\ge2^{.6784J}$. The two-coordinate version of separation shows that **each** of the three short observations is injective on the group of distinct endpoints.
2. If there are too many endpoints, groups with at least $2^{.302J}$ members carry most of them. Entropy subadditivity for each of the three injections forces a mean Hamming distance above $.43J$ over the three prefixes of two uniform group members. This is a count of pairs in a finite set. It says nothing about random parity along an orbit.
3. For a fixed fraction of pairs the distance is at least $.42J$. Pool over the actual incoming words, keeping only $\ell,n,m$ and the three differences. There are at most $O(2^{(.32+.0016+c_0)J} E^2)$ difference choices. Now the **joint** three-prefix injection applies across incoming words. Each pair is encoded once in the product of three translated dyadic trees. Summing over the full product costs mass one, even when the occupied subset has arbitrary correlations. The mismatch saving is at least $.021J$ bits before costs. All charges leave $.001476J$ in the squared bound up to logarithmic errors.
4. Low paths enter a smaller box. A short auxiliary iteration halves the ordinary-image exponent excess over $\alpha$ per block. Sixteen such blocks suffice after a low visit in the first four. Shifting to the visit clock costs only $20J+1$ choices. Taking $k=20J$ bounds every later visit by nested images.

Consequently a distinct segment of length $N$ has peak $\gg_Q N^{1/\beta_3}$. In the summability consequences of §12 one can now take $\beta_3<\sigma<1$. Neither argument prevents a trajectory escaping through successively higher shells. Neither forces the conditional one-child estimate for every path in the unconditioned translation tree of the previous paper proof.

## 4. Counterchecks on branch claims

[The tree experiment](../experiments/three_windows.py) takes **every** $y$ with $y,T^Jy,T^{2J}y\in[H/4,H]$, without an intermediate floor. It counts a level as open along $y$ exactly when some other start has the same lower bits and flips this bit, subject to the same information and a different endpoint. There is no representative selection. For $J\le14$ direct pair comparisons checked the sibling lookup. The endpoint convention implements a question about distinct targets. It can close a level whose alternatives all coalesce.

* Holding both counts fixed, use no other information, then the second prefix, then both later prefixes. At $J=20$ the 9,788 starts gave 122,337, 53,707 and 2,334 open levels summed over paths. The last observation improved 9,658 starts. Some paths still had six open levels.
* Separately impose no tags or odd counts, and require existence of a bounded predecessor exactly $J$ steps back, then two such predecessors. The predecessor sets are drawn from $[1,H]$, without controlling intermediate excursions. Here too the current and following two rows must lie in the same band. At $J=20$ there were 71 starts with the deeper past. Among these 69 lost at least one open level relative to one predecessor. Two did not. This comparison is conditional on endpoint heights and cannot serve as a universal contraction.
* On the actual shortened orbit of 77031 at time 139, take $J=14$. The five sampled values are $(8255,9919,11918,4774,5741)$. Earlier bounded witnesses are present on that trajectory itself. For the current value 11918 the last experiment has 8, 7 and 2 open levels. In the separate test with both counts given, the numbers are 8, 1 and 0. In general an available earlier witness may belong to another orbit, so the [record](../experiments/three_windows_results.json) also prints the actual earlier values.

**A deterministic obstruction without height control.** Fix any two earlier parity words and any $0<n<J$ for the odd count of the next word. Every continuation of length $J$ with $n$ ones occurs from a positive integral start by parity coding of the concatenation. Pick a word ending in $01$. Up to the last bit both symbols are feasible at every split along it, because the remaining suffix contains both symbols. Only the last bit is forced. Different words can be realized with different endpoints by taking sufficiently separated positive lifts. This defeats linear branch elimination from earlier parity data and an odd count alone if heights are unbounded. These separate lifts need not be successive visits of any one orbit.

## 5. Comparing successive times on a single orbit

**Paper theorem 13.4.** Fix $A\ge1$ and $Q$. Let $H=2^J\to\infty$ and $N/J\to\infty$. Compare two stretches $x_t,x'_t$ of length $N$, in particular at any lag on a single nonrepeating orbit. Assume both magnitudes stay in $[H/A,AH]$ and the two values being compared are distinct at each time. No matching counts are supplied. Then
$$
 \frac{1}{NJ}\sum_{t<N}v_2(x'_t-x_t)\longrightarrow0.
$$
The valuation is exactly the number of matching initial parity bits. For fixed $\delta>0$, at most $o(N)$ positions begin an agreement of $\lceil\delta J\rceil$ bits. Also, if $m$ of the $N$ positions disagree, $mJ/N\to\infty$. In fact the lengths of the at most $m+1$ agreement runs sum to $N-m$ and each run of length $r$ contributes at least $r(r+1)/2$. This is stronger than a constant number of disagreements per window. It still allows zero density of mismatches.

Here is how to avoid assuming the two trajectories have the same counts. Take $K$ rows spaced by $J$ steps, for **fixed** $K$, restarting the cumulative counts on each such segment. Group rows by the difference between the two cumulative odd counts. Each path's count at row $i$ is
$$
 piJ+\log_3|x_{iJ}/x_0|+O_{A,Q}(KJ2^{-J}).
$$
There are at most $2\lceil4\log_3 A+1\rceil+1$ distinct differences. Inside each group the counts **between any two rows** agree. The argument of §2 now works on arbitrary successive gaps in the group. If the sum of dyadic agreements in a group exceeded $(1+\epsilon)J$ along a sequence, retain only rows whose agreements divided by $J$ tend to positive limits on a subsequence. The real-form product loses at most a polynomial in $J$ for the carries. Every exceptional relation forces a fixed multiple of one row difference to be divisible by the power of three from the previous gap, which contradicts that row's long dyadic agreement. See the proof of Theorem 13.4 for the exact vector.

Thus each group costs at most $(1+o(1))J$ agreement bits. Partition every time residue modulo $J$ into successive lists of $K$ rows. At most $KJ$ terms are left over. The normalized limit superior is at most the group count bound divided by $K$. Only now let $K$ grow. Taking dimension $K=N/J$ in the external theorem directly would not justify the result.

**Failure at shorter duration.** Pick upper convergents $s/q$ of $p$ and put $J=q^2$. Prescribe the first $J$ parity bits by the increments of $\lceil is/q\rceil$, and take the unique start in $[H,2H)$. The discrepancy above $pi$ is less than 2 throughout. The affine identity keeps the orbit in $[H,20H]$ for large $q$. Every complete period of $q$ bits expands strictly, yet the two stretches at lag $q$ match at all $N=J-q$ positions. The normalized sum has limit inferior at least $1/2$. Neither a pointwise mismatch density nor an identical conclusion at $N/J\to1$ follows from height confinement.

The [exact construction and lag checks](../experiments/lag_agreement.py) verify five rational approximations by integer powers, including $q=84,s=53,J=7056$. In that example all 6,972 bits agreed with the shifted trajectory and the normalized sum was $775/1568$. The [record](../experiments/lag_agreement_results.json) also covers seeds 27, 77031 and 837799 at $6\le J\le21$, $A=16$, on maximal common-band intervals of at least $3J$ positions before the first repeat. The 616 intervals gave 29,453 direct parity comparisons and 10,204 matched-gap tests of the count and carry identities. These finite checks do not estimate the ineffective threshold.

## 6. Reproduction and next questions

Run at the repository root with assertions enabled. The lattice search can take a few minutes.

~~~sh
python3 experiments/lag_agreement.py > /tmp/lag.json
diff -u experiments/lag_agreement_results.json /tmp/lag.json
python3 experiments/three_windows.py > /tmp/three.json
diff -u experiments/three_windows_results.json /tmp/three.json
python3 experiments/three_window_lattice.py > /tmp/lattice.json
diff -u experiments/three_window_lattice_results.json /tmp/lattice.json
g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=undefined experiments/window_history.cpp -o /tmp/fast
/tmp/fast > /tmp/fast.txt
g++ -std=c++17 -O3 -Wall -Wextra -Werror -DDIRECT_STEPS experiments/window_history.cpp -o /tmp/direct
/tmp/direct > /tmp/direct.txt
diff -u experiments/window_history_results.txt /tmp/fast.txt
diff -u /tmp/fast.txt /tmp/direct.txt
python3 experiments/audit_history.py
cd lean
lake build
lake env lean Audit.lean
lake env leanchecker -v ColoredCarry
~~~

The [first CI job](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49391532202/job/152016779704) checked 802 declarations. The [second CI job](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49392665881/job/152020778799) at 3337ceb reports 1,056 build jobs and 822 declarations within the allowlist. Local replay passed on 25 modules including the import root.

The immediate challenge is to show that the previous observations along one surviving path can be specified at lower total cost than the exclusions they cause. Look for savings across **overlapping** histories. In particular, long sequences of times can share the same odd counts while their earlier residues still differ. Treating those residues as given in every comparison would charge them zero bits repeatedly. There is no deterministic argument here forcing enough repeated data to prevent divergence.
