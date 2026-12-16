# Ordering long prefixes and bounding failures of coefficient descent

15 December 2026. [Exact comparisons](../experiments/open_prefix.py) and [output](../experiments/open_prefix_results.txt). Write $x_i=T^i(x_0)$ for the shortened positive map. For a block of length $n$ with $s$ odd inputs write $\lambda=n\ln2-s\ln3$. Coefficient contraction means $\lambda>0$. All times below count shortened steps.

## 1. Every pair keeps its order through a finite horizon

Set
$$
 X=28\cdot10^{18},\quad (B,A)=(10439860591,6586818670),\quad
 (v,u)=(630138897,397573379).
$$
**Theorem.** In any path with all states at least X, every pair of states at positive separation less than B differs by more than 2,680,000,000. The direction of the difference agrees with the homogeneous multiplier on that subpath. No external computation of Collatz orbits is needed for this statement.

For a subpath from y to z of length k and odd count t, put $g=k\ln2-t\ln3$. By [the quarter shift](Open-window-charge.md),
$$
 \ln\frac{z+1/4}{y+1/4}=-g+H,\qquad
 H=\sum_{i<k}\ln(1+1/(4x_i+1)),\qquad 0<H<k/(4X),
$$
where indices are relative to the subpath. Thus $|z-y|\ge X|-g+H|$ by integration. The vectors $L=(v,u)$ and $U=(B-v,A-u)$ have determinant one and bracket $\log_3 2$ in slope. A vector strictly inside the cone is a positive integral combination and has length at least B. Below B a contracting vector therefore has form $aL-bU$ with $a\ge1,b\ge0$, and an expanding vector has form $aU-bL$ with the same coefficient restrictions.

Let $l=X(v\ln2-u\ln3)$ and $h=X((A-u)\ln3-(B-v)\ln2)$. Expansion gives $X(-g+H)>h$. For contraction with $a=1$, $k\le v$ and $X(g-H)>l-v/4$. With $a\ge2$ we have $X(g-H)>2l-B/4$. The minimum of these three bounds exceeds 2,680,000,000 by rational log enclosures. This proves the assertion even for pairs whose earlier member is far above X.

Consequently, a first coefficient contraction failing to drop from $x_0\ge X$ requires at least B steps. Every proper prefix expands and hence stays above the start. At length B only the mediant $(B,A)$ could fail, since outside the cone the same bounds still hold at B. Combining this result with [Rozier and Terracol, Corollary 5.4](https://arxiv.org/pdf/2502.00948), which reports equality of stopping and coefficient stopping times through X, gives the **same length obstruction for every start above one**, conditional on that external finite computation. It does not extend their bound on arbitrary paradoxical paths descending below X along the way.

## 2. A reusable estimate with an arbitrary floor

Here $x_0,\ldots,x_{n-1}$ are distinct, $x_0,\ldots,x_n\ge m\ge X$, and $n\ge n_0\ge B$. No ordering of the two endpoints is needed. Denote by H the full correction in §1. Use one of the following rows of [Shared-lifts](Shared-lifts.md) with $M=2^{71}$. A smaller floor can only decrease the word multiplicity allowance, since the interval width scales with m. For larger floors split each progression into consecutive pieces of at most the reference capacity U. With $d=\lceil m/m_*\rceil$, the enlarged capacity is at most $dU$ by $1+\lfloor dz\rfloor\le d(1+\lfloor z\rfloor)$ for $z\ge0$. Each piece has its own translated origin and forbidden index, so the total mass is at most d times the reference bound.

| $\beta$ | reference floor $m_*$ | exponent $a$ |
|---|---:|---:|
| 0.86 | $1.023M$ | 21.12 |
| 1.07 | $2376\cdot2^{60}$ | 17.48 |

Take $K=70$, $n_0>2^T$, $d\le 2^f$ and
$$
 b=(T-a-f)/(K\beta),\quad c=b+1.5/(K\beta),\quad
 L_*=(1-10^{-12})\left[b-\frac{c(1074088+K+6)+345/(K\beta)}{n_0}\right].
$$
When $0<b<c<80/81-0.62$ and $L_*>0$,
$$
 \frac{mH}{n}<\frac{1.8205+2(16785921)/n_0-L_*}{12}. \tag{1}
$$
Indeed use [the open-window proof](Open-window-charge.md) with upper mass $2^{a+f}$. The only possible multiples of three occur in the initial halving run, including its terminating odd input. All such starts below $81m$ lie in a single doubling progression inside $[m,81m)$, so there are at most seven since $2^7>81$. Discard those windows in addition to the $K-1$ missing terminal starts and the 1,074,088 cut allowance. All higher starts already count towards J in the open-window proof. The leading redistribution cost stays at most 345 by nonnegativity of the omitted windows. Both the phase grid discrepancy and $K/(3m)<10^{-12}$ hold already at X. Jensen gives $E/n\ge L_*$ as there. Finally $H<\sum 1/(4x_i)$ and $3m\sum 1/x_i=\sum c_i-E$ give (1). All numerical applications below take $f=0$.

## 3. The first possible exceptional endpoint

Suppose $x=x_0\ge X$ and the first contraction at B does not drop. This starts odd since an even start drops immediately. Section 1 gives distinct inputs. Use (1) with $n_0=B,T=33.28,\beta=1.07$ and $m=\min(x,2376\cdot2^{60})$. Then $m\lambda/B\le mH/B<0.13441$. Since the counts are $(B,A)$, this forces
$$
 x<120.23\cdot2^{60},\qquad 0\le x_B-x<1120000000 .
$$
Indeed the first inequality holds for m and is strictly below its clipping threshold. Hence $m=x$. Also $X\lambda/B>0.02715$. With $e=x_B-x$,
$$
 \frac{Xe}{X+e+1/4}\le x\ln(1+e/(x+1/4)) < B(0.13441-0.02715).
$$
The left side at 1,120,000,000 already exceeds the right. The endpoints form the unique closest pair, with every intervening state more than 2,680,000,000 above the endpoint by §1. Equality $e=0$ is excluded using the external convergence verification below $2^{71}$. Positive e is still possible under these inequalities. Verifying convergence alone supplies no upper bound of B on the first drop.

## 4. A restriction on every high segment, including repeated inputs

Take $P=2075\cdot2^{60}$. For any positive-length segment with **all states including both endpoints** at least m and $x_n\ge x_0$, we obtain
$$
 \frac{M\lambda}{n} <
 \begin{cases}
 0.12412 & m=M,\\
 0.12207 & m=P .
 \end{cases}
$$
The proof uses a fixed floor, so there is no upper restriction on the actual starting value.

Suppose a violation exists and choose one of least length. If $x_i=x_j$ for $0\le i<j<n$, the segment from i to j and the path with this lap removed are both shorter, nonempty and satisfy the same floor and endpoint conditions. Gaps add, so the original scaled ratio is a weighted average of two strictly smaller-than-threshold ratios. This rules out repeated inputs while allowing $x_n=x_0$.

For this distinct witness $\lambda>0$ and $M\lambda/n<M/(4m)\le1/4$ by §1. As in [Odd-density](Odd-density.md), this puts $s/n$ strictly between $A/B$ and $C/D=65470613321/103768467013$. Hence
$$
 (n,s)=i(B,A)+j(D,C),\qquad i,j\ge1.
$$
The ratio increases with $i/j$ and is below both thresholds at $i=j=1$. Thus $i>j$. For each $t=1,\ldots,t_*$ put $n_0=(t+1)B+tD$, $T=\lfloor100\log_2 n_0\rfloor/100$. Use (1) with $\beta=0.86$ and multiply by $M/m$.

* For $m=M$ take $t_*=20$. For $m=P$ take $t_*=25$.
* If $j=t<t_*$ then $n\ge n_0$. The checked upper bound is strictly below the ratio at $(i,j)=(t+1,t)$, a contradiction.
* If $j\ge t_*$ use the last row. Its bound is strictly below the stated threshold.

This proves both claims. The strict bounds at $m=M,P$ respectively force $19i<20j$ and $24i<25j$ for positive gaps. The latter gives $i\le j$ below 2,865,648,050,691. The second row applies to all nontrivial positive cycles by the [Bařina verification dashboard](https://pcbarina.fit.vut.cz/) reporting convergence below P on 15 December 2026. That external premise is unnecessary for an individual segment known to satisfy its floor.

| Inclusive limit | Earlier 0.1243 | 0.12412 at M | 0.12207 at P |
|---|---:|---:|---:|
| $2^{41}$ | 115 | 115 | 115 |
| $2^{42}$ | 462 | 462 | 457 |
| $2^{43}$ | 1853 | 1852 | 1822 |

These count distinct lengths passing each scalar inequality alone. The sharper row uses a higher floor. No improved least period follows. A trajectory avoiding descent from a high seed must pass the corresponding inequality at every prefix, yet the proof supplies no reason it must fail one.

## Reproduction and scope

Run python3 experiments/shared_lifts.py and compare with shared_lifts_results.txt, then run python3 experiments/open_prefix.py. The transfer rerun matched byte for byte. The second script checks the mass exponents, logarithmic comparisons, boundary constants and census by exact arithmetic. An initial one-window allowance for multiples of three overlooked repeated initial halvings. The corrected seven-start allowance was rerun with identical printed bounds.

[QuarterShift.lean](../lean/ColoredCarry/QuarterShift.lean) proves the branch identity and cleared product for every finite compatible input word. [CI at 9e609dd](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49628127887/job/152841468565) passed 1,084 jobs and audited 1,425 declarations. Both new lemmas use propext and Quot.sound. The ordering theorem, weighted bounds and numerical deductions are paper arguments with exact checks. No priority claim.
