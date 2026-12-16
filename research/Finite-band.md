# A full-denominator exclusion above the mechanical band

For a primitive nontrivial positive **integer** cycle of the shortened Collatz map, let $n$ be the period, $s$ its number of odd inputs and $m$ its minimum. Assume the verification of positive starts below $2^{71}$ reported by [Bařina's project](https://pcbarina.fit.vut.cz/). Then
$$
 n\le 2^{4096}\quad\Longrightarrow\quad
 \frac{\#\{i:x_i>5.251\,m\}}n>\frac1{10000}.                         \tag{1}
$$
This extends the long-period rows of [Cycle spread](Cycle-spread.md) to the smaller candidate periods too. The argument counts the parity itineraries over one carefully chosen interval of logarithmic phases and how many excluded windows a single high state can explain.

**Consequence for words.** Write $S_j$ for the number of ones in the first $j$ bits and $Q_j=3^{S_j}/2^j$. For every length $n\le2^{4096}$ with $s>0$, $Q_n<1$ and
$$
 1<Q_j\le 5.25\qquad (0<j<n),
$$
the carry $B=\sum_{i:w_i=1}2^i3^{s-1-S_i}$ fails $2^n-3^s\mid B$, with the sole exception $w=10$. In particular this excludes the entire $9/2$ band of [independent swaps](Dual-sum.md), over the stated period range, from integral closure. No restriction on a list of test primes is needed. The proof gives a necessary condition, without deciding larger excursions or unrestricted periods.

[Checker](../experiments/finite_band.py) · [Output](../experiments/finite_band_results.txt). Run the checker alongside [cycle_spread.py](../experiments/cycle_spread.py). This is a paper proof with exact arithmetic checks. The cutoff is an external premise. The period range is covered by inequalities, without enumerating the words.

## 1. The backward count of required windows

The two branches are $x/2$ and $(3x+1)/2$. Set $p=\log_3 2$, $\theta_i=\{\log_3(x_i/m)\}$, and $\lambda=n\ln 2-s\ln 3$. Indices are cyclic. The phase after $j$ steps is
$$
 \theta_{i+j}=\{\theta_i-jp+\epsilon_{i,j}\},\qquad
 0\le\epsilon_{i,j}\le j/(3m\ln3),
$$
by summing the odd corrections $\log_3(1+1/(3x))$. On every circular arc the proportion of phases is within $\Delta=10^{-6}$ of the arc length. Indeed, with $a=10590737$ and $q=16785921$ we have $\gcd(a,q)=1$ and $|p-a/q|<1/q^2$. Every block of $q$ consecutive phases is within $1/q+q/(3m\ln3)$ of a translated uniform grid, point by point. Enlarging the arc, using its complement and averaging over block starts proves the bound $4/q+2q/(3m\ln3)<\Delta$ since $m\ge2^{71}$.

Write $W=5.251$ and $w=\log_3 W$. Choose one open sector $I=(u,v)$ with $w-1<u<v<1$ and a window length $k\le242$. For the starts in $I$ whose entire window of $k+1$ states is at most $Wm$, the initial log height lies in $(u,v)$ itself since no higher shell is possible. Each prefix of $j$ operations with $t$ ones must satisfy
$$
 u+t-jp\le w,\qquad v+t-jp+10^{-15}\ge0.
$$
Indeed the actual log height is between these two affine bounds, and $\epsilon_{i,j}<10^{-15}$. Starting from count zero with multiplicity one, append bits 0 and 1 and discard every new count violating either condition. Keep multiplicities. The final total $C$ bounds the number of possible itineraries. Directed rational enclosures can only enlarge the count.

Suppose $m\le M$ and $M(3^v-3^u)<2^k$. Distinct low starts in the sector have distance less than $2^k$. Equal parity words would multiply that distance by $3^t/2^k$ with integer outputs, forcing the original difference to be divisible by $2^k$. Thus at most $C$ starts in this sector can keep their whole window low.

Let $A=1+\#\{1\le j\le k:\|jp\|_{\mathbb R/\mathbb Z}\le v-u+10^{-15}\}$. One high state can occur in at most $A$ of the sector windows. Take the earliest starting occurrence among the $k+1$ preceding and current positions. Every later starting occurrence in the same sector must have one of the indicated lags by the phase equation. This counts all starting shells, including windows already high at their first position. Since at least $n(v-u-\Delta)$ starts enter the sector, for $n\ge N$ the high proportion satisfies
$$
 \frac{\#\{x_i>Wm\}}{n}
 \ge \frac{v-u-\Delta-C/N}{A}.                                       \tag{2}
$$

## 2. Certifying the sectors

For $n<2^{125}$ we need tight bounds on $m$ at small candidate periods. Let $O$ and $R$ be the sums of $1/x_i$ over odd and all inputs. An even step increases the reciprocal by $1/x_i$. An odd step decreases it by $(x_i+1)/(x_i(3x_i+1))>1/(3x_i)$. Telescoping gives $O<3R/4$. Thus
$$
 0<\lambda < O/3 < R/4,\qquad
 \frac{m\lambda}{n}\le\frac{1}{12n}\sum_i 3^{1-\theta_i}
 \le \frac{2/\ln3+2\Delta}{12}<0.152.
$$
The discrepancy inequality follows by integrating the arc-count bound over level sets of the decreasing function of total variation 2.

Start with the bracketing fractions $a/b=6586818670/10439860591<p<c/d=65470613321/103768467013$ and $bc-ad=1$. If $s/n\le a/b$ the bound $m<0.152/(\ln2-(a/b)\ln3)$ contradicts $m\ge2^{71}$. Every fraction strictly inside the bracket has denominator at least $b+d$, by writing its numerator and denominator vector as an integer combination with both coefficients positive. Hence $n\ge114208327604>2^{36}$.

Insert the mediant and retain the bracket containing $p$ until $b+d\ge2^{125}$. Each update of the lower endpoint $a/b$ records a minimum period $b$ and the upper bound $M=0.152b/(b\ln2-a\ln3)$ for all periods from $b$ to just before the next lower update. In fact a larger admissible odd fraction would have to lie in the current bracket and hence have denominator at least the next mediant denominator. This argument includes unreduced odd fractions.

The checker verifies 157 records with interval bounds for both logarithms. Twenty consecutive groups of records suffice. For each group use $N$ from its first and $M$ from its last record. The prescribed sectors pass the diameter test and (2), with a lower bound exceeding $0.000127$ in every group. For example, at record 1 (indexing from 0), $N=217976794617$, $k=70$, and $I=(0.79418588,0.80628567)$ give $C=2579890176$, $A=2$. The exponential comparisons use 24 terms after the constant, with a geometric upper bound on the tail.

For $2^{125}\le n\le2^{4096}$ use [Cycle spread, §§1–5](Cycle-spread.md) with $W=5.251$, high proportion $1/10000$, phase parameter 9 and weight parameter 12. The checker calls that proof's exact period bound and inequality test, giving positive margins over both subranges. This finishes (1).

## 3. Turning state spread into a carry obstruction

Suppose the prefix conditions hold and $D=2^n-3^s$ divides $B$. The integer $x_0=B/D$ realizes the specified bits and returns, by the parity-class identity $x_0\equiv-3^{-s}B\bmod 2^n$ and the affine endpoint formula. Every proper nonempty prefix has $Q_j>1$, so its output strictly exceeds $x_0$. Thus the period is primitive, starts at its minimum $m=x_0$, and the case $m=1$ gives only 10. For the rest use $n>2^{36}$. The last bit must be zero and $1/2<Q_n<1$, since the only one-bit word with a contraction is 0 and $s>0$. The multiplicative correction over a period is $\exp(\lambda)=1/Q_n<2$. All partial corrections lie between 1 and that number.

If $m\ge2000n$ then $\lambda<s/(3m)\le1/6000$. Therefore every state is at most $5.25\exp(1/6000)m<5.251m$, violating (1).

If $m<2000n$ then every state is below $21000n$. Here a separate 51-bit count suffices, even without the upper cutoff on $n$. At each position before the last step the log multiplier is
$$
 S_j-jp=\{-jp\}+h_j,\qquad h_j\in\{0,1\}.
$$
The extra level 1 requires $\{-jp\}\le z=\log_3(5.25/3)$. Include $j=0$ with height zero. For a 51-bit factor starting at $i$ and ending before the final state, put $u=\{-ip\}$. The 52 phases are $\{u-tp\}$ for $0\le t\le51$. Partition by the 52 cuts $\{tp\}$, using half-open intervals. In each cell all phase increments are fixed. The eligible sites for level 1 form a subset of those eligible at the left endpoint, since the phases increase without wrapping inside the cell. There are at most 28 such sites, as checked by counting how many cuts lie in a closed arc of length $z$ ending at a cut. Given the levels, each bit is forced by consecutive log multipliers, whose difference is the bit minus $p$.

Thus at most $52\cdot2^{28}$ parity factors are possible. Each occurs at most $1+21000n/2^{51}$ times by the same parity congruence. Including 51 omitted starts near the period boundary gives
$$
 n\le51+52\cdot2^{28}(1+21000n/2^{51})<n/2
$$
for $n>2^{36}$, a contradiction. This finishes the finite exclusion. The [seven-sum argument](Ordered-sums.md) treats periods beyond this range under a smaller height cap.
