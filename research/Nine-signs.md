# Signed sums beyond the first consecutive choices

**Claim under the finite verification premise.** For any nontrivial positive integer cycle of the shortened Collatz map, write $m$ and $M$ for its smallest and largest inputs. The argument below gives

$$
\boxed{M>4.501m}.
$$

Here an odd step takes $x$ directly to $(3x+1)/2$. The intermediate value $3x+1$ does not count toward $M$. For a word with at least one odd step, final multiplier below one and every proper nonempty prefix multiplier in $(1,4.501]$, the only possible positive integer return is the word 10.

This is a paper argument with exact finite calculations, subject to review. It strengthens the [seven-term bound](Ordered-sums.md). The new proof has not been formalized in Lean. The small-period case uses [Bařina's reported verification](https://pcbarina.fit.vut.cz/) below $2^{71}$. There is no claim of priority, exclusion of wider cycles or resolution of divergence.

**Reason for the split.** At range $9/2$ the normalized digits can first vary at consecutive steps. Four-term differences can then remain nonzero through many gaps. We bound them backwards and inspect nine positions before one member reaches the minimum. If at least 13 histories are common, we can choose signs on four terms that distinguish many sums. If at most 12 are common, the histories convey too little information even for sums of three terms. Sections 4–6 prove the two alternatives.

## 1. Long cycles and two sizes of cluster

Take the primitive period $n$, $L=\log_2 n$, $p=\log_3 2$, $\beta=1-p$. Write $S_j$ for the number of odd steps before position $j$ and $Q_j=3^{S_j}/2^j$, using any cut. For $L>4096$ suppose either $M/m\le4.501$ or $\max_{j<n}Q_j/\min_{j<n}Q_j\le4.501$.

We give the preliminary packing details because [Ordered sums, §2](Ordered-sums.md) used a slightly smaller ceiling. In the multiplier case $x_0\le4.501m$ and $M<21m+2n$ by the affine prefix formula there. Use $v_i=\log_3(x_i/m)$ in the actual case or $v_i=\log_3(Q_i/\min Q)$ in the other. Both lie in $[0,1.370]$. Over $\ell_0=\lceil L\rceil$ steps not wrapping past the cut,
$$
 v_{i+t}=v_i+S_{i+t}-S_i-tp+\rho,\qquad 0\le\rho<0.001.
$$
The error is zero in the second case. In the first case $m\ge n/4$ by packing distinct integers, so $\rho\le\ell_0/(3m\ln3)$. Partition starting heights into at most 2000 intervals of width 0.001. Relative to the lower endpoint $a$, the two possible counts at time $t$ can both fit only if $\{a-tp\}$ lies in an arc of length 0.372. No three consecutive phases fit since the shortest arc containing three has length $1-\beta>0.63$. If $m\le n^{1.2}$ then $M<23n^{1.2}$. Each length-$\ell_0$ parity word fixes one residue modulo $2^{\ell_0}$ and occurs at most $32n^{0.2}$ times. The counts determine the word, so
$$
 n/2<n-\ell_0\le2000\cdot2^{2\ell_0/3+2}\cdot32n^{0.2}<n/2.
$$
Hence $m>n^{1.2}$. The total multiplicative correction around a period is at most $\exp(n/(3m))$, so in either case $M/m\le4.501\exp(n/(3m))<5$.

Put $Y_i=2x_i+1$, $Y_*=2m+1$, $v'_i=\log_3(Y_i/Y_*)$, $\phi_i=\{v'_i\}$. Then $\max v'_i<1.369273$. With $b_i=x_i\bmod2$,
$$
 2Y_{i+1}=3^{b_i}Y_i+1,\qquad
 v'_{j+t}=v'_j+S_{j+t}-S_j-tp+\rho_{j,t}.
$$
Extend the counts through repeated periods. Up to $3n+50$ steps, $0\le\rho_{j,t}\le(3n+50)/(2m\ln3)<10^{-12}$. Thus in any arc the proportion of $\phi_i$ differs from its length by less than $10^{-9}$. Indeed each cyclic block of $q=103768467013$ phases lies within $1/q+q/(2m\ln3)$ of the translated uniform grid from $65470613321/q$, using its verified error $<1/q^2$. Enlarge arcs on both sides, also apply to complements, and average over all cyclic block starts.

Use starts $j$ near phase $1/2$, where $v'_j=\phi_j$. The two frames are

| Frame | Starting phases | $\epsilon$ | Variable interval endpoint $W$ |
|---|---|---:|---:|
| Wide | $[.5,.505875]$ | .0059 | .3752 |
| Narrow | $[.5,.500003]$ | .000005 | .3693 |

Use $z_t=\{.5+\epsilon+t\beta\}$, $r_t=z_t-\epsilon$, $c_t=r_{t+1}-r_t+p$. As in [Ordered sums, §3](Ordered-sums.md), write
$$
 v'_{j+t}=r_t+u_{j,t}+e_{j,t},\qquad
 u_{j,t}=\phi_j-.5+\rho_{j,t},\qquad Z_{j,t}=3^{1-e_{j,t}}Y_{j+t}.
$$
Here $0\le u_{j,t}<\epsilon$, $e_{j,t}\in\{0,1\}$, $e_{j,0}=0$ and $e_{j,t}=1$ is possible only when $z_t\in[0,W]$. Call these times variable. The initial range and the integer part of the phase identity give these facts even near wraparound. We have
$$
 2 Z_{j,t+1}=3^{c_t}Z_{j,t}+3-2e_{j,t+1}. \tag{1}
$$
The odd integers $Z$ keep strict order. A difference of at least two can only shrink to a tie, and a tie forces equal next digits by (1) modulo four, then equal actual next states, impossible in a primitive period. Also $Z_{j,n}=Z_{j,0}$ in these frames since $\phi_j$ stays away from the phase cut and $n\beta$ differs from an integer by at most $n/(3m\ln3)$.

For $L\le4096$ the [finite-band proof](Finite-band.md) already gives a stronger actual bound and the required word exclusion. For $4096<L\le4\cdot10^6$, use the [rational approximation certificate](Entropy-bridge.md) with the wide frame, which contains at least $n/8192$ starts. This rules out both hypotheses. For the rest take $L>4\cdot10^6$ and use the [signed Padé estimate, §5](Signed-pade.md), which gives $m<n^{5.13}/3$. Set $\ell=\lceil5.13L\rceil+12$. Any signed sum of at most four normalized values is in $(-2^{\ell-1},2^{\ell-1})$ since $Z\le3(2M+1)$. The signed digit counts in the next $\ell$ steps determine that sum. Iterating (1) gives it modulo $2^\ell$ by oddness of the multiplier. The signs are fixed in each application.

## 2. Differences at successive variable times

Compare signed sums with the same sign pattern. Put $D_t$ equal to the rival normalized sum minus the selected one, and $\delta_t$ equal to the selected digit sum minus the rival one. Then $D_t$ is even and
$$
 D_t=3^{c_{t-1}}D_{t-1}/2+\delta_t .
$$
Only variable times can have $\delta_t\ne0$. Write $a=1-2\beta$, $c=3\beta-1$, $u=W-\beta$. The phase increment is $\beta$ modulo 1. The first return table follows by adding it one, two or three times. At a variable time with phase $z$, let $d$ be the gap to the next one and $k$ the sum of the multiplier bits in that gap.

| Phase | $d$ | Next phase | $k$ | Bound $B(z)$ for four terms |
|---|---:|---|---:|---:|
| $[0,u]$ | 1 | $z+\beta$ | 1 | 34 |
| $(u,a-c)$ | 3 | $z+c$ | 2 | 32 |
| $[a-c,a)$ | 3 | $z+c$ | 2 | 40 |
| $[a,W]$ | 2 | $z-a$ | 1 | 48 |

In each case
$$
 2^d\mid D_t,\qquad D_{t+d}=3^k(D_t/2^d)+\delta_{t+d}. \tag{2}
$$
Divisibility follows from evenness at the last time before the next variable time. For four terms when $D_n=0$, the bound $|D_t|\le B(z_t)$ holds for all variable times through $n$ by backwards induction. The last such difference is zero because no correction follows it before $n$. The target bounds for the four rows are at most $48,40,48,34$, respectively, using $W-a<a-c$. Applying $2^d\lfloor(B_{\rm next}+4)/3^k\rfloor$ gives the last column.

**Three distinct terms.** In either frame, at any start time $0\le t_0<n$ all sums of subsets of a fixed size at most three are distinct. Otherwise cancel shared terms, begin at $D_{t_0}=0$ and follow the remaining lists. At a fresh variable time, a nonzero value requires a one-step gap because $|\delta|\le3$. The next gaps must be 2 then 3. The possible magnitudes after divisibility are at most $2,4,0$, using (2) and $3+3<8$ at the last update. Among variable times, only the first two positions of these short runs can have nonzero differences.

At time $A\in(t_0,t_0+n]$ when the largest remaining normalized member hits the actual cycle minimum it must be the only one with $e=0$. Otherwise its normalized value would be the smallest possible, or another would be at least as large. Consequently $|\delta_A|=1$ and $0\le z_A\le\epsilon$. This phase cannot be the second or third position in the run above, whose phases are at least $\beta$ and $\beta-a$. A fresh difference of magnitude one contradicts evenness. The lookahead fits inside the time horizon of §1.

**Counting variable times.** The counts in any $\ell$ successive steps are bounded by $.37521\ell+10$ and $.36931\ell+10$ for the wide and narrow frames. More generally an arc of length $\{q\beta\}$, with one endpoint included, is visited in $s$ steps within 10 of $s\{q\beta\}$ for the following three choices.

| $q$ | Interval containing $\{q\beta\}$ |
|---:|---|
| 11847 | $(.3752,.37521)$ |
| 6325 | $(.3693,.36931)$ |
| 3414 | $(.005821,.005822)$ |

For a translated starting phase $z$, use $1_{[0,\{q\beta\})}(z)=\{q\beta\}+\{z-q\beta\}-z$. Summing telescopes up to the oscillation of $\sum_{i=1}^q\{z-i\beta\}$. Sorting the translated breakpoints $b_i=\{j\beta\}$, $0\le j<q$, from $i=0$ gives oscillation $1+\max_i(qb_i-i)-\min_i(qb_i-i)$ by the slope and jumps. The [numerical checker](../experiments/nine_bounds.py) verifies strict ordering and bounds with rational intervals.

## 3. Nine earlier positions and a common population

Use as anchors the starts $x$ with $\phi_x\in[.50587,.505875]$. Here $x$ is a position index. Let $A=A(x)$ be its first time reaching the actual minimum. Discard the at most 27 anchors with $A<27$. There are still more than $n/2^{18}$ anchors. All comparisons in this section use the wide frame at time zero. At exposure $.00002<z_A<.000031$ since $z_A=\epsilon-u_{x,A}$. The preceding variable positions, given as lags from $A$, are

| Lag | 2 | 5 | 8 | 10 | 13 | 16 | 18 | 21 | 24 | 27 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Reverse bound | 48 | 40 | 32 | 48 | 40 | 32 | 48 | 40 | 32 | 32 |

This follows by testing $z_{A-d}=\{z_A-d\beta\}$ for all $1\le d\le27$. Write $D^*$ for the set of the first nine lags. The last lag is used only as a boundary.

Define $U$ to be all cycle indices $i$ for which
$$
 \phi_i\in[1-.00585,1-.00001].
$$
Attach the same nine-bit history to $i$ for all anchors, the digits $\lfloor v'_{i-d}\rfloor$ for $d\in D^*$ in increasing order. Call a history frequent if at least $|U|/2^{18}$ members of $U$ have it. At most $512|U|/2^{18}<.000012n$ indices in $U$ have any other history.

For each anchor $x$, move every $i\in U$ back by $A(x)$ steps to $j=i-A(x)\bmod n$. These companions lie in $[.5,.50587)$ in starting phase and hence below every anchor. Indeed $\phi_j$ equals $\phi_x+\phi_i-1$ up to an error of size below $10^{-9}$ by subtracting the two phase equations at $A$. Moreover the wide-frame digits $e_{j,A-d}$ equal the attached history. The intrinsic phases there are $\{-d\beta\}$ shifted down by between $.00001$ and $.00585$ up to the tiny drift. The nine centers are between $.0474$ and $.3568$ and their intervals from $-.006$ to $+.0001$ about each center are disjoint. In particular there is no wrap in taking the integer parts of the aligned heights.

## 4. The finite test

Suppose two signed four-tuples, each an anchor with positive sign and three lower companions with fixed signs, have the same initial normalized sum. Require disjoint position pools for different slots. Cancel common entries, then move negative terms to the opposite side. The disjoint pools leave two sets of distinct indices of the same size. If distinct tuples share any entry, the size is at most three and §2 rules out the collision. Otherwise pick the tuple with larger anchor as the selected one. Its anchor is the largest of all eight normalized starts. At its exposure the only zero level is the anchor's, so $|\delta_A|=1$. Equation (2) at lag 2 forces
$$
 D_{A-2}\equiv4\pmod8,\qquad |D_{A-2}|\le48.
$$
Here $D_n=D_0=0$ by §1, so the reverse bounds apply. For each lag, complement the digits of negatively signed slots, adding the same constant to both sides. If the selected count is $v$ the rival count can be relaxed to any value in $[0,4]$. In reversing (2) retain all integers
$$
 D_{\rm earlier}=2^d(D_{\rm later}-\delta)/3^k,\qquad v-4\le\delta\le v,
$$
within the table's earlier bound. An empty set at any point rules out that tuple against every rival.

**A five-count example.** Suppose the selected signed tuple, after complementing its negative slots, has counts $(2,1,2,1,2)$ at lags $2,5,8,10,13$. Start with the twelve possibilities $-44,-36,\dots,44$ at lag 2. Each row below uses the count at the input lag and lists the allowed differences one variable time earlier.

| Input lag | Count | Earlier lag | Remaining differences |
|---:|---:|---:|---|
| 2 | 2 | 5 | $-40,-32,-24,-16,16,24,32,40$ |
| 5 | 1 | 8 | $16,24$ |
| 8 | 2 | 10 | $20,24,32$ |
| 10 | 1 | 13 | $24$ |
| 13 | 2 | 16 | None |

At the last step $24-\delta$ is between 22 and 26. None of these integers is divisible by 9. Even an unrestricted rival cannot produce the required difference. This example forbids a collision under the exposure hypotheses. It does not ban a five-bit parity substring.

**Finite lemma.** For any fixed nine-bit anchor, if a collection of histories passes this test for every choice of three companions from the collection, with repetitions, and every assignment of their signs, it contains at most 12 histories.

The [Python checker](../experiments/nine_signs.py) constructs the complete table for $5^9$ count vectors. Exactly 1,038,429 pass. A history and its complement are interchangeable since the signs are free, so use 256 complement classes. For each anchor discard classes failing a triple of one class, then join classes when both multiplicities of a two-class triple pass every sign choice. Extend partial cliques by candidates adjacent to all members, checking every newly formed distinct triple. Pruning is only by the incumbent size versus the number of remaining vertices plus the partial size. This exhausts the possible collections and gives at most six classes. Simultaneous complementation preserves feasibility, which the checker verifies. An [independent C++ implementation](../experiments/nine_signs.cpp) checks all 512 anchors and gives the same maximum. The examples attaining 12 concern the relaxed finite test only.

## 5. Thirteen or more frequent histories

The anchor's own nine digits are fixed, because at the nine preceding positions the same intrinsic heights before the cycle minimum are read without wrap. By the lemma choose one failing triple of frequent histories and fixed signs. For each anchor the corresponding three pools are obtained by the shifts in §3. They can be made disjoint across slots as follows.

Color every position in the lower starting interval $[.5,.50587)$ independently with one of three equiprobable colors. Retain color $i$ for companion slot $i$. For each anchor and each slot, the pre-color pool size $s$ is at least $|U|/2^{18}$. The random retained size has mean $s/3$ and variance $2s/9$. By Chebyshev's inequality, the probability of retaining fewer than $.30s$ is at most $200/s$. The union bound over three slots and averaging over anchors gives a single coloring with all three sizes sufficient for at least half the anchors. This uses no independence across anchors. Fix it and retain those anchors.

Sample an anchor uniformly from the retained set and sample the three companions independently conditional on it, each uniformly from its pool. Write $X$ for this ordered tuple of positions. All tuples have distinct signed sums by §4. There are at least $n/2^{19}$ anchor choices and more than $n/2^{28}$ choices per companion. Every companion lies in a common domain of size at most $.005871n$. The lower bound $.30|U|/2^{18}$ exceeds $.005871n/2^{20}$. Consequently, in bits,
$$
 H(X)>4L-110,\qquad
 K=\sum_i H(X_i)-H(X)<60 .
$$
Indeed, the anchor entropy cancels in $K$, and for each companion the difference between its marginal entropy and its entropy conditional on the anchor is less than 20.

By §1 the $V$ counts of the four possibly complemented digits at variable times from 1 through $\ell$ determine the signed sum and hence $X$. We have $V\le.37521(5.13L+13)+10$. The [dependent count bound](Renyi-bound.md) gives
$$
 H(X)\le hV+(4-h)K/.0011<4L-19000,\qquad h=144313/70000 .
$$
This contradicts the lower bound. It is important here to charge for the dependence introduced by the choice of companions.

## 6. At most twelve frequent histories

Now use the narrow frame with $N\ge n/2^{19}$ starts. Take a window beginning just after $t_0$, where $0\le t_0<n$, of length $\ell$. Call a time $t$ marked if $t_0+25\le t\le t_0+\ell$ and
$$
 z_t\in[1-.00002-\gamma,1-.00002),\qquad \gamma=\{3414\beta\}.
$$
By §2 the number $B$ of marks is at least $.005821(\ell-24)-10>.00582\ell$. Each mark uses the nine coordinates $t-d$ for $d\in D^*$. These are variable because their phases are the nine centers from §3 displaced down by between $.00002$ and $.00002+\gamma$. The bands are disjoint, so no coordinate is used twice. For every row $j$, the phase $\phi_{j+t}$ belongs to the defining interval of $U$, since $r_t+u_{j,t}\in[z_t-.000005,z_t)$. The nine digits in the block equal the attached history of $j+t$ by the same no-wrap check.

For uniform $t_0$ and uniform row, the expected number of marked blocks carrying an infrequent history is at most $.000012\ell$. Indeed, for each window offset and fixed row the actual index is uniform on the cycle as $t_0$ varies. Discarding the mark condition can only increase the number of bad occurrences. Fix $t_0$ with this row average or less. At least half the rows have at most $.006B$ bad blocks by Markov's inequality. Pigeonhole their sets of bad blocks. There are at most $2^{H_2(.006)B}$ choices by the binomial theorem, with binary entropy $H_2(.006)<.053$. This leaves a code of $R$ rows with
$$
 \log_2 R\ge L-20-.053 B .
$$
On the same $G\ge.994 B$ good blocks every row uses the common alphabet of at most 12 histories. The remaining variable coordinates are unrestricted.

**Collision count.** Encode each of these rows by its $V$ binary variable digits in the window, calling the vector $v_j$. For $h=1,2,3$ let $E_h$ count ordered pairs of $h$-tuples of rows with equal vector sums, allowing repetitions. Equal vector sums imply equal initial normalized sums at $t_0$ by (1) and the size bound in §1. By §2 a collision must repeat some index among the $2h$ slots. For a fixed opposite-side pair of equal slots there are $R E_{h-1}$ choices. For a same-side pair the count is at most that number as well. Indeed for $F(\theta)=\sum_j \exp(2\pi i\langle v_j,\theta\rangle)$ on the unit torus, orthogonality gives $E_h=\int|F|^{2h}$. Identifying two same-side slots replaces two factors by $F(2\theta)$ or its conjugate of modulus at most $R$, leaving $2h-2$ ordinary factors. A union bound gives
$$
 E_3\le 15\cdot6\,R^3
$$
since $E_1=R$.

For the reverse inequality normalize the row measure to mass one. Its triple-sum collision probability is $E_3/R^6$, the integral of the sixth power of the Fourier transform's modulus, hence convex in the measure. Reflecting any unrestricted digit $v\mapsto1-v$ preserves that probability. Averaging over all such reflections can only decrease it and leaves independent uniform bits on the $V-9G$ unrestricted coordinates, independent also of the good blocks. A fair bit summed three times has collision probability $20/64$. On each good block the triple sum has at most $\binom{14}3=364$ values, since the order of the three histories does not matter. Cauchy–Schwarz on the joint support handles arbitrary correlations between blocks. Thus
$$
 \frac{E_3}{R^6}\ge (20/64)^{V-9G}364^{-G}.
$$
Combining, with $\lambda_*=\log_2(64/20)$,
$$
 3(L-20)-7\ \le\ 1.67808 V-\big(.994\cdot6.59-3\cdot.053\big) B ,
$$
since $9\lambda_*-\log_2 364>6.59$ and $\log_2 90<7$. But $V\le.36931(5.13L+13)+10$ and $B>.00582\cdot5.13L$. At $L=4\cdot10^6$ the left side exceeds the resulting upper bound by more than 46,000 bits, with increasing margin. This rules out the second case.

## 7. From cycles to candidate words

For a length-$n$ word with $s>0$ ones, $Q_n<1$ and $1<Q_j\le4.501$ for $0<j<n$, an integral closing point would realize the bits by the affine parity congruence in [Finite band, §3](Finite-band.md). Every interior state would exceed the starting value, so the cycle would be primitive. The trivial cycle gives only 10. For the rest the finite-band word theorem applies at $L\le4096$. Above it the multiplier hypothesis excluded here holds because $Q_0=1$. This argument does not assume that every primitive cycle has such a cut. The actual range bound was proved separately for every cut.

## Reproduction

The [Lean build and axiom audit](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49640450640/job/152885612236) at 20911c5 passed with 1,475 declarations audited. The [three new local lemmas](../lean/ColoredCarry/OrderedSums.lean) verify the three-term reset, the arithmetic for the four rows of the reverse bounds, and the congruence at the minimum. The passage from cycle geometry to these hypotheses, the enumeration, the logarithmic estimates and the information bounds are outside Lean.

Run from the research branch root with Python 3.9 or later and assertions enabled. The continued-fraction certificate is the slow step. The last two commands are an independent cross-check of the finite search and use C++17.

```sh
python3 experiments/signed_pade.py
python3 experiments/entropy_cf.py
python3 experiments/nine_bounds.py
python3 experiments/nine_signs.py
python3 experiments/renyi_bound.py
g++ -std=c++17 -O3 experiments/nine_signs.cpp -o /tmp/nine_signs
/tmp/nine_signs
```

Recorded results for [phases and margins](../experiments/nine_bounds_results.txt), [Python search](../experiments/nine_signs_results.txt), [C++ search](../experiments/nine_signs_cpp_results.txt), [dependent counts](../experiments/renyi_bound_results.txt), [approximants](../experiments/entropy_cf_results.txt) and [integrals](../experiments/signed_pade_results.txt). The separate [small-period check](../experiments/finite_band.py) is unchanged.
