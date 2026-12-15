# A restriction on constructing Collatz periods from two integer vectors

15 December 2026. A paper proof with an [exact arithmetic certificate](../experiments/odd_density.py). The only external numerical premise is [Bařina’s verification below $2^{71}$](https://pcbarina.fit.vut.cz/), also reported in [the 2025 paper](https://doi.org/10.1007/s11227-025-07337-0). This argument uses no irrationality-measure bound.

Take the shortened map $T(x)=x/2$ for even inputs and $T(x)=(3x+1)/2$ for odd inputs. Write $n$ for the primitive period of a hypothetical nontrivial positive integer cycle, $s$ for its number of odd inputs and $m$ for its minimum. Put $M=2^{71}$ and $\lambda=n\ln2-s\ln3$.

[The follow-up proof](Cyclic-weights.md) uses the bound below as an intermediate step. It tightens the coefficient to 0.127 and the verification target to $2376\cdot2^{60}$.

## Result

$$
\boxed{0<Q:=M\lambda/n<0.128.}
$$

Here the factor is the **fixed verified floor** $M$. A bound with $m$ in place of $M$ would be stronger. This distinction matters when the actual minimum is large.

Every candidate has a unique representation
$$
(n,s)=i(10439860591,6586818670)+j(103768467013,65470613321)
$$
by positive integers $i,j$. We obtain the necessary rule
$$
\boxed{14i<15j.}
$$
For $n<1723564774651$ this forces $i\le j$. Equivalently, in that range one can use only nonnegative combinations
$$
(n,s)=i(114208327604,72057431991)+(j-i)(103768467013,65470613321).
$$
These are constraints on counts. The vectors are not presumed to be valid orbit segments.

The [earlier phase bound](Phase-reciprocal-budget.md) gives $Q<0.15176$. Comparing these two tests, with the same fixed floor and testing every integer pair including noncoprime counts, gives the following counts of different periods.

| Inclusive limit | Pass $0<Q<0.15176$ | Pass $0<Q<0.128$ | Eliminated by tightening |
|---|---:|---:|---:|
| $2^{40}$ | 34 | 30 | 4 |
| $2^{41}$ | 141 | 120 | 21 |

The four removed through $2^{40}$ are **695,689,826,215**, **809,898,153,819**, **924,106,481,423** and **1,038,314,809,027**. Every ordering of the steps is covered. The shortest surviving period in this calculation is still 114,208,327,604. Section 5 gives a sufficient verification target of $2384\cdot 2^{60}$ to remove that shortest survivor. This comparison concerns the two stated tests only. No priority or improved published minimum period is claimed.

## 1. Phase and reciprocal cost

Write $p=\log_3 2$. For cyclic indices let
$$
a_i=x_i\bmod2,\quad h_i=\lfloor\log_3(x_i/m)\rfloor,\quad
\theta_i=\{\log_3(x_i/m)\},\quad c_i=3^{1-\theta_i}.
$$
Use $i,j$ as local indices in the proof when there is no risk of confusion with the vector coefficients. The exact logarithm identity is
$$
\log_3(x_{i+t}/m)=h_i+\theta_i+\sum_{v<t} a_{i+v}-tp+
\epsilon_{i,t},\quad
0\le\epsilon_{i,t}=\sum_{v<t}a_{i+v}\log_3(1+1/(3x_{i+v}))
\le t/(3m\ln3).
$$
Thus $\lambda=(\ln3)\epsilon_{i,n}>0$. By the cyclic grid estimate in [§4 of the spread proof](Cycle-spread.md), applied using $m\ge M$, the phase discrepancy is at most $10^{-6}$. This part uses only one verified rational approximation to $p$. The mean of $c_i$ is below $2/\ln3+2\cdot10^{-6}<1.8205$ by integrating the arc estimate for its level sets.

Set $R=\sum_i 1/x_i$, $O=\sum_{i:a_i=1}1/x_i$ and $E=\sum_i c_i(1-3^{-h_i})$. The reciprocal increment on even steps is $1/x_i$, while on odd steps it is $-(x_i+1)/(x_i(3x_i+1))<-1/(3x_i)$. Summing gives $O<3R/4$. Then $\lambda<O/3<R/4$. Since $3mR=\sum_i c_i-E$,
$$
Q\le \frac{m\lambda}{n}<\frac{1.8205-E/n}{12}<0.15176. \tag{1}
$$

## 2. Why only three ranges of periods matter

Write $(B,A)=(10439860591,6586818670)$ and $(D,C)=(103768467013,65470613321)$. We have $BC-AD=1$ and $A/B<p<C/D$. At odd fraction $A/B$, $Q>2$, so (1) and positivity imply $A/B<s/n<C/D$. The exact coefficients are $i=Cn-Ds$ and $j=Bs-An$. Both are positive integers. Conversely $Q(i,j)=M(\ln2-(Ai+Cj)\ln3/(Bi+Dj))$ increases strictly with $i/j$.

The following strict comparisons are certified by the positive series for logarithms with a geometric tail.

| $i/j$ | Bound |
|---|---|
| $1$ | $Q(1,1)<0.128$ |
| $6/5$ | $Q(6,5)>0.15176$ |
| $13/12$ | $Q(13,12)>0.1303$ |
| $14/13$ | $Q(14,13)>0.129$ |
| $15/14$ | $Q(15,14)>0.128$ |

Assume for contradiction $Q\ge0.128$. Then (1) forces $m<(0.15176/0.128)M<6M/5$. We have $1<i/j<6/5$, hence $j\ge6$ and $i\ge7$. Therefore $n\ge7B+6D=695689826215>2^{39.3}$.

We will prove $Q<0.1303$ at this size under the contradiction hypothesis. This forces $i/j<13/12$ and hence $j\ge13$, $i\ge14$, so $n\ge14B+13D=1495148119443>2^{40.4}$. The same count will then give $Q<0.129$. Thus $i/j<14/13$, so $n\ge15B+14D=1609356447047>2^{40.54}$. A final application gives $Q<0.128$.

## 3. A weighted 68-step count

Put $k=68$, $\eta=k/(3m)<10^{-12}$, $r=1-\eta$. Define
$$
w_i=\gamma(h_i)c_i,\quad W=\sum_{i<n}w_i,\quad
W_i=\sum_{t=0}^{k-1}w_{i+t},\quad J=\#\{i:h_i\ge4\}.
$$
Here $\gamma(h)=1-3^{-h}$ for $0\le h\le3$ and $\gamma(h)=2/3$ for $h\ge4$. The higher shells supply a margin,
$$
E\ge W+\tfrac{26}{81}J, \tag{2}
$$
since $1-3^{-4}-2/3=26/81$ and $c_i\ge1$.

Partition $[0,1)$ at the $k+1$ cuts $\{jp\}$ for $0\le j\le k$, including zero, and append 1. From starts in shells $0,1,2,3$ discard those with $\theta_i$ at circular distance at most $\eta/\ln3$ from a cut. Per shell and cut the two possible pieces of this neighbourhood have total length in the **integer input coordinate** at most $81m\ln3\,(2\eta/\ln3)=54k$. Distinctness of the inputs bounds the number discarded by
$$
B_0=4(k+1)(54k+2)<2\cdot10^{-6}n.
$$

We claim the retained starts satisfy
$$
\sum_{\rm retained} 2^{-W_i/r}<2^{423/20}. \tag{3}
$$

**Transitions.** In a cell $[l,v)$ the ideal phases $u_t=\{\theta_i-tp\}$ and decisions $d_t=1_{u_t<p}$ have no wrap or threshold crossing in the cell interior. The two relevant cuts at time $t$ are $\{tp\}$ and $\{(t+1)p\}$. For retained starts the positive correction does not change the integer part at any $t\le k$. The next shell is exactly $h+a_{i+t}-d_t$. Both possible successors are allowed in the count if nonnegative. The actual $c_{i+t}$ is at least $e^{-\eta}3^{1-u_t}\ge r\,3^{1-u_t}$.

**Initial multiplicities.** For a fixed cell and starting shell $h$, the allowed real interval has diameter $m3^h(3^v-3^l)$. Starts with identical length-$k$ parity words differ by a multiple of $2^k$ by the affine recurrence. Hence the multiplicity of any word in this cell and shell is at most
$$
U_h=1+\left\lfloor\frac{(6M/5)3^h(3^v-3^l)}{2^k}\right\rfloor .
$$
These are exact rational calculations because $3^{\{jp\}}=2^j3^{-\lfloor jp\rfloor}$.

A cycle contains no multiple of three. Every odd step gives a nonzero residue modulo three and subsequent even steps preserve that property. Within a single residue class modulo $2^k$ the integers of the interval form a progression of step $2^k$, with one multiple of three in every full group of three. Hence we may replace $U_h$ by $V_h=U_h-\lfloor U_h/3\rfloor$. This is valid even when fewer than $U_h$ integers lie in the interval because $u-\lfloor u/3\rfloor$ is nondecreasing.

**Propagation.** Start the vector of masses with $(V_0,V_1,V_2,V_3)$. If $v=\{jp\}$, using $j=0$ for $v=1$, the limit of $u_t$ as the starting phase approaches $v$ from below is $1-\{(t-j)p\}$. Put $b_t=3^{\{(t-j)p\}}$. At each step leave mass at shell zero unweighted and multiply the mass at each positive shell $h$ by an upper bound for $2^{-\gamma(h)b_t}$. Send the result to both nonnegative successors, adding contributions at equal heights. This bounds every summand in (3) with its possible multiplicity, allowing extra paths.

The [checker](../experiments/odd_density.py) uses the common right-edge routine from [the longer count](Exact-phase-transfer.md). It orders cuts by a reduced $S/N$ satisfying $0<p-S/N<1/(2kN)$ and $N>k$. For $|d|\le k$, floors of $dp$ agree with those of $dS/N$ since every nonzero residue for $d\ne0$ is separated from an integer by at least $1/N$. The same argument preserves threshold comparisons, including exact equalities. The checker reduces $b_t$ by a factor $1-10^{-36}$, uses $0.6931<\ln2$, reciprocates a degree-12 positive exponential sum and rounds weights and masses upward to multiples of $2^{-256}$. If $P$ is the resulting integer sum over all cells and terminal shells in these units, the checked inequality $P^{20}<2^{423}(2^{256})^{20}$ proves (3).

## 4. Closing the contradiction

For $n\ge2^T$ take $b=(T-423/20)/k$. If $F$ starts are retained then $F\ge n-J-B_0$. For $F>0$, each index belongs to at most $k$ retained windows, so convexity and (3) give
$$
F\,2^{-kW/(rF)}\le\sum_{\rm retained}2^{-W_i/r}<2^{423/20}\le n\,2^{-kb}.
$$
Take logarithms and use $F\log_2(F/n)\ge-2(n-F)$. It follows that
$$
W/n\ge r\big[b-(b+2/k)(J+B_0)/n\big].
$$
For $F=0$ the right side is nonpositive. In all three rows below $b+2/k<26/81$, so (2) absorbs the omitted high starts. Thus
$$
E/n\ge r\big[b-(b+2/k)B_0/n\big].
$$

| $T$ | $b$ | Upper bound from (1) |
|---|---:|---:|
| $39.3$ | $18.15/68$ | $Q<0.1303$ |
| $40.4$ | $19.25/68$ | $Q<0.129$ |
| $40.54$ | $19.39/68$ | $Q<0.128$ |

This completes §2 and the contradiction. In particular $Q(15,14)>0.128$ implies $14i<15j$. If $i>j$ this requires $j\ge15$, $i\ge16$, giving the advertised cutoff $16B+15D$.

## 5. A sufficient verification target for the first surviving period

At the smallest surviving pair $(n,s)=(114208327604,72057431991)$, $Q>0.113934$ and $n>2^{36.73}$. In fact every cycle at this odd fraction would have
$$
\boxed{m<2384\cdot 2^{60}.}
$$

To see this, (1) first gives $m/M<0.15176/Q<4/3$. Repeat §3 with $4M/3$ in the diameter bound. The new upper mass is below $2^{21.18}$ by the rational certificate. For a mass bound $2^a$ write $b=(36.73-a)/68$. Both applications satisfy $b+2/68<26/81$. Keeping the exact discarded-start allowance at $n_0=114208327604$, §4 gives
$$
\frac{m}{M}<
\frac{1.8205-(1-10^{-12})[b-(b+2/68)B_0/n_0]}{12Q}.
$$
With $a=21.18$ this is below $6/5$. The original diameter estimate and $a=21.15$ are now valid. The resulting bound is below $2384/2048$, as claimed. Multiples of this pair have the same $Q$ and larger $n$, so the same lower bounds for the period and the same calculation apply.

Consequently, verification of convergence for every input below $2384\cdot 2^{60}$ would imply $n\ge217976794617$ for every nontrivial positive cycle. Indeed, below that period the construction rule forces $j\ge i\ge1$ and leaves only $(i,j)=(1,1)$, since $B+2D=217976794617$ and $2(B+D)>B+2D$. The [verification project](https://pcbarina.fit.vut.cz/) reported $2075\cdot2^{60}$ when checked on 15 December 2026. The larger target is sufficient for this deduction. It has not been verified here.

## 6. Reproduction and limits

Run `python3 experiments/odd_density.py` in the repository. It imports the standard-library-only scripts for the spread and phase estimates. The finite census runs over positive $i,j$ with $Bi+Dj$ below the chosen limit. Each computed interval lies strictly on one side of each relevant threshold. The program also asserts uniqueness of the odd count per surviving period. This can be seen directly since consecutive choices for $s$ change $Q$ by $M\ln3/n$.

The calculation rules out specific lengths even if one can arrange their parities very freely. It still permits infinitely many count pairs. For example scaling $(i,j)=(1,1)$ by any common factor keeps $Q$ unchanged. Whether such a pair admits even one integral primitive cycle requires more information. These are paper arguments with checked finite inequalities, without Lean verification.
