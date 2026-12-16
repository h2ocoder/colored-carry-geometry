# One progression for all suffixes of a parity prefix

15 December 2026. [Exact certificate](../experiments/shared_lifts.py) and [output](../experiments/shared_lifts_results.txt). This is a paper proof with rational checks using the same external premise as [Odd-density](Odd-density.md), convergence below $M=2^{71}$ as reported by [Bařina](https://pcbarina.fit.vut.cz/). The separate Lean results below concern even charges only.

## Consequences

For a nontrivial primitive positive cycle of the shortened map of length $n$, with $s$ odd inputs, minimum $m$ and $\lambda=n\ln 2-s\ln 3$,
$$
 0<Q=M\lambda/n<0.1243.
$$
In the [base coordinates](Odd-density.md) $(n,s)=i(B,A)+j(D,C)$ this forces $19i<20j$. Therefore **$i\le j$ below 2,294,606,412,671**. In particular through $2^{41}$ every surviving count pair is a nonnegative combination of $(B+D,A+C)$ and $(D,C)$. There are 115 candidate lengths through that limit, down from 119 with [cyclic weights](Cyclic-weights.md). The four extra exclusions are 1,837,773,102,255, 1,951,981,429,859, 2,066,189,757,463 and 2,180,398,085,067. All 30 earlier survivors through $2^{40}$ remain.

At the first surviving odd fraction the minimum satisfies $m<2343\cdot2^{60}$. The external dashboard reported $2075\cdot2^{60}$ when checked. No extension of its computation is claimed. As in the base proof, verification below the new sufficient target would imply period at least 217,976,794,617.

## The joint count

Use the phase construction, discrepancy, and inequality $m\lambda/n<(1.8205-E/n)/12$ from [Odd-density §§1–4](Odd-density.md). Take $K=70$, $T=56$, $d=14$ and $r=1-K/(3m)$. Use the same cuts through time K, retaining starts in shells 0 through 3 outside the same cut neighborhoods. The allowance is $B_0=4(K+1)(54K+2)$. In each cell the transitions $h\mapsto h+a_t-d_t$ are fixed given the input parity $a_t$, where $d_t$ is the downward crossing indicator for the ideal phase. Negative heights are forbidden.

Set $\gamma=(0,2/3,8/9,26/27,0.62)$ and $G=(0,2,6,10,0)$, using the last entry at all heights at least four. Put $w_i=\gamma(h_i)c_i$, $W=\sum w_i$ and $J=\#\{i:h_i\ge4\}$. Then $E\ge W+(80/81-0.62)J$. For the two positive parameters $\beta$ in the table below charge
$$
 V_i=G(h_i)+\sum_{t<K}\left(\beta w_{i+t}/r-G(h_{i+t})/K\right).
$$
All summands are nonnegative and $\sum_i V_i=K\beta W/r$ exactly by rotation. For a cell $[l,v)$, assign a step in shell $h$ weight $2^{-\beta\gamma(h)b_t+G(h)/K}$, where $b_t$ is the ideal right-edge value from the base proof. Products including $2^{-G(h_0)}$ upper bound $2^{-V_i}$ on retained starts. The checker uses exact rational $b_t$, the lower bound $0.693147<\ln2$, the reciprocal of the degree-14 exponential partial sum, and rounds products up at scale $2^{256}$.

**One prefix.** Fix starting shell $h_0$, a cell and a length-T word ending at shell h. Its odd count is $a=h-h_0+\sum_{t<T}d_t$. The real starting interval and parity coding place all inputs for this prefix in a single progression $x_0+2^T q$, $0\le q<U$, where
$$
 U=1+\lfloor R M 3^{h_0}(3^v-3^l)/2^T\rfloor,\qquad m<R M.
$$
Take the first representative in the interval and pad any missing positions. Since no cycle input is divisible by three, one common class $q=e\bmod3$ is forbidden. By the affine prefix equation all time-T states are $y_0+3^a q$. This is the common spacing in [PrefixGap.lean](../lean/ColoredCarry/PrefixGap.lean). The two progressions use the **same** q.

**One suffix table.** Let $f_h(z)$ be the upper weight for the last d steps starting at shell h and residue $z\bmod 2^d$, zero if a shell goes negative. Compute backwards from terminal weight one. For residue $2u$ read the next row at $u$, and for $2u+1$ at $3u+2$, reduced modulo the next power of two. Apply the appropriate shell crossing and multiply by the step weight. With j steps left, all rows at heights at least $4+j$ coincide since none of their charged heights can fall below four.

For $h<4$ the suffix contribution for that prefix is bounded by
$$
 \max_{z\bmod 2^d,\ e\bmod3}
 \sum_{\substack{0\le q<U\\q\not\equiv e\pmod3}}
 f_h(z+3^a q).
$$
The maximum relaxes the relation between z and e once per prefix. Neither may be chosen anew for each suffix. Because the stride is odd, every z occurs as the beginning of a length-U interval in the periodic stride ordering. Subtract the smallest of the three sums by absolute index modulo three. Translation merely permutes the three possible exclusions. For $h\ge4$ use the weaker $(U-\lfloor U/3\rfloor)\max f_h$. Propagate prefix weights separately per starting shell and add at equal h before multiplying by these bounds. All prefixes in that group have the same a. No suffix or prime-density discount is multiplied in afterwards.

## Exact inequalities

For $\sum_{\rm retained}2^{-V_i}<2^A$ and $n\ge n_0>2^L$ put $b=(L-A)/(K\beta)$ and $c=b+3/(2K\beta)$. Jensen's inequality for the F retained starts and $F\log_2(F/n)\ge-3(n-F)/2$ give $W/n\ge r[b-c(J+B_0)/n]$ (trivial for zero starts). The checker verifies $c<80/81-0.62$ in each use, so
$$
 E/n\ge (1-10^{-12})(b-c B_0/n_0).
$$

| R | beta | A | L | lower period $n_0$ |
|---|---|---|---|---|
| 1.023 | 0.86 | 21.12 | 40.74 | $17B+16D$ |
| 1.023 | 0.86 | 21.12 | 40.98 | $20B+19D$ |
| 2376/2048 | 1.07 | 17.48 | 36.73 | $B+D$ |

Suppose $Q\ge0.1243$. Monotonicity and $Q(1,1)<0.1243$ force $i>j$, so the earlier cyclic result gives the first lower period. The actual minimum obeys $m/M<0.15176/0.1243<1.23$. **The earlier fixed-floor bound 0.127 cannot simply be substituted for an actual-minimum bound.** Rerunning the 65-step proof at $R=1.23$ gives upper mass below $2^{21.55}$ and $m\lambda/n<1.023(0.1243)$, hence $m/M<1.023$. Row one now gives $Q<0.1249<Q(19,18)$, forcing $i/j<19/18$ and the second lower period. Row two gives $Q<0.1243$, a contradiction. Since $Q(20,19)>0.1243$, the stated coordinate rule follows. Row three uses the previous minimum bound at $i=j$ and divides the actual-minimum estimate by $Q(1,1)$.

Run python3 experiments/shared_lifts.py with assertions enabled. The direct checks compare 1,272 suffix entries with stepwise iteration and the sliding maximum with exhaustive translations and deletions at depths 1 through 6. The full runs evaluate both 14-bit suffix tables with exact integers. Floating-point parameter exploration was used only to select candidate constants.

## Independent formal result and limits

In the shifted coordinate $x+1$, write $A_0=0$, $A_{j+1}=3A_j$ on odd steps and $A_{j+1}=A_j+2^j$ on even steps. [EvenCharge.lean](../lean/ColoredCarry/EvenCharge.lean) proves $A_n=C_n+2^n-3^{s_n}$, monotonicity of $A_j/3^{s_j}$ by cross multiplication, and $A_n=(2^n-3^{s_n})(x+1)$ on exact return. Dividing by $3^{s_n}$ bounds the prefix sum by $(2^n/3^{s_n}-1)(x+1)$. The sharper subtraction of the remaining even charges in [equation (2)](Shift-floor.md) is separate. The first build failed on a recursive rewrite. [Corrected CI](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49620970237/job/152815821552) built 1,081 jobs and audited 1,327 declarations using only propext, Classical.choice and Quot.sound. This does not formalize the weighted count.

The same odd fraction survives at all common multiples under the scalar Q test. The suffix maximum still chooses an unknown origin for every prefix. Next constrain that origin by keeping the preceding ternary digits and the next rotated interval on the same q. No collision is forced for every cycle, and the rotation cancellation here needs periodicity. It gives no fixed-seed escape exclusion.
