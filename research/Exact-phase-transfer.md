# A finite phase count for large periods

Use the shortened Collatz map $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. Consider a hypothetical primitive positive integer cycle with $n$ steps, $s$ odd inputs, minimum $m$ and logarithmic gap $\lambda=n\ln2-s\ln3$.

**Restriction.** Suppose $n\ge2^{125}$ and either $m\le 2\cdot10^{37}n$ or $\lambda\ge 8\cdot10^{-39}$. Then
$$
 \boxed{\frac{m\lambda}{n}<\frac{7549}{58125}<0.130,}
 \qquad \#\{i:x_i\ge3m\}>\frac{0.262}{3}\,n.
$$
No coprimality or cycle verification cutoff is needed. Sections 1–4 first establish a slightly stronger excursion count for one proposed pair where the phase calculation simplifies.

$$
 n=58747876685935641174643852319853461199,\qquad
 s=37065783360303743706198517700062797662
 \quad\Longrightarrow\quad
 \boxed{\frac{m\lambda}{n}<\frac{7549}{58125}<0.130.}
$$

This strengthens the $0.15176$ coefficient in [the phase estimate](Phase-reciprocal-budget.md) in the stated range. The ingredients are a finite version of [weighted shell counting](Weighted-shell-excursions.md), alignment at the minimum, and integer separation within the angular cells. The [Python certificate](../experiments/exact_phase_transfer.py) checks the constants by rational arithmetic. All logarithms are natural unless marked otherwise.

## 1. When the rotation labels become exact

Start the cycle at $x_0=m$. Put $a_i=x_i\bmod2$, $S_i=\sum_{j<i}a_j$ and
$$
 C_i=\sum_{j<i}a_j\ln(1+1/(3x_j)).
$$
Multiplication of successive ratios gives $C_n=\lambda>0$, hence $m<s/(3\lambda)$. The exact certificate checks
$$
 \gcd(n,s)=1,\qquad 8653\cdot10^{-42}<\lambda<8654\cdot10^{-42},
 \qquad n\lambda<\ln3.
$$
Set $p=s/n$, $u_i=\{-ip\}$ and $\delta_i=(C_i-i\lambda/n)/\ln3$. We have
$$
 \log_3(x_i/m)=S_i-\lceil ip\rceil+u_i+\delta_i.
$$
For $0<i<n$ the nonzero phases $u_i$ are at least $1/n$ away from an integer and $|\delta_i|<1/n$. At $0,n$ the correction is zero. This proves exact identities for the shell, phase and increments.
$$
 h_i=\lfloor\log_3(x_i/m)\rfloor=S_i-\lceil ip\rceil\ge0,
 \quad \theta_i=u_i+\delta_i,\quad
 h_{i+1}=h_i+a_i-1_{u_i<p}.
$$
Extend these variables cyclically. The same identities hold for any coprime pair with $n\lambda<\ln3$.

## 2. How many weighted paths fit?

Write $c_i=3^{1-\theta_i}$, $w_i=(2/3)c_i 1_{h_i>0}$ and fix $k=248$. We claim
$$
 \sum_{i:h_i\le2}2^{-W_i}<2^{60},
 \qquad W_i=\sum_{t=0}^{k-1} w_{i+t}. \tag{1}
$$

**One angular interval per label sequence.** Sort the $k+1$ points $\{jp\}$ for $0\le j\le k$, beginning with zero, and append 1. On a half-open interval $[l,v)$ between consecutive cuts, every function $u\mapsto\{u-tp\}$ for $0\le t<k$ is increasing without wrapping, and its comparison to $p$ is fixed. The only possible breaks are at $\{tp\}$ and $\{(t+1)p\}$. Write $v\equiv jp\pmod1$ for the unique cut index $j$, using $j=0$ for 1. The maximum width $g$ is below $0.0086$.

**Integer separation.** If $h_i=h\le2$ and $u_i\in[l,v)$, then
$$
 m3^{h+l}e^{-\lambda}\le x_i\le m3^{h+v}e^{\lambda}.
$$
This interval has diameter at most $27m(g\ln3+3\lambda)<2^k$, by $e^{\lambda}\le1+2\lambda$ for this tiny gap, $e^{-t}\ge1-t$ for $t\ge0$, and the bound $m<s/(3\lambda)$. At fixed cell and starting shell, equal parity words of length $k$ therefore force equal inputs. Indeed their difference times a power of three (possibly 1) is divisible by $2^k$ by the affine equation. The inputs are distinct over a primitive cycle. Thus we may count each word at most once per initial shell and cell.

**Transfer.** At time $t$ in this cell the limit of the ideal phase as the start approaches the right endpoint from below is $1-\{(t-j)p\}$. Hence
$$
 c_{i+t}\ge e^{-\lambda}3^{\{(t-j)p\}}
 \ge (1-10^{-36}) 2^{t-j}3^{-\lfloor(t-j)s/n\rfloor}
 =:b_{t-j}.
$$
For the second inequality use $3^p=2e^{-\lambda/n}$ and $|t-j|\le k$. Initialize one unit of mass at each height 0, 1 and 2. At each $t$ multiply the masses at all positive heights by $2^{-2b_{t-j}/3}$ and leave the mass at zero unchanged. From height $h$ add the weighted mass to each nonnegative successor
$$
 h-1_{\{l-tp\}<p},\qquad h+1-1_{\{l-tp\}<p}.
$$
These two moves encode the possible parity choices. We can overcount inconsistent paths. The upper weights and separation argument ensure the sum over all cells and terminal heights bounds the left side of (1).

For a rational upper bound on the weight, take $z=(2/3)b_{t-j}(6931/10000)$ and use the reciprocal of $\sum_{a=0}^{12} z^a/a!$, since $6931/10000<\ln2$. Round this bound and all weighted masses upward to multiples of $2^{-256}$. The script iterates all 249 cells and proves the rounded sum is below $2^{60}$, yielding (1).

## 3. Charging every position

Let $W=\sum_{i<n}w_i$, $J=\#\{i<n:h_i\ge3\}$, $M=n-J$, and let the full loss be
$$
 E=\sum_{i<n}c_i(1-3^{-h_i})\ge W+8J/27.
$$
The extra $8/27$ follows from $1-3^{-3}-2/3=8/27$ and $c_i>1$. By convexity of $2^{-x}$ and the fact that each position appears at most $k$ times in the selected windows,
$$
 M2^{-kW/M}\le\sum_{i:h_i\le2}2^{-W_i}<2^{60}.
$$
Here $M>0$ since the cycle contains its minimum. As $n>2^{125}$,
$$
 kW>M(\log_2 M-60)\ge65(n-J)-2J.
$$
Use $x\ln x\ge x-1$ at $x=M/n$ and $1/\ln2<2$. Since $8/27>67/248$ we obtain the restriction at this pair
$$
 \boxed{E/n>65/248.}
$$
In particular the cycle needs more than $65n/744$ inputs at least $3m$, since each such input contributes less than three and all lower ones contribute zero.

## 4. From loss to a bound on the minimum

Write $R=\sum_i 1/x_i$ and $O=\sum_{i:a_i=1}1/x_i$. The reciprocal increments on even steps are $1/x_i$, and on odd steps are $-(x_i+1)/(x_i(3x_i+1))<-1/(3x_i)$. Summing around the cycle gives $O<3R/4$, so $\lambda<O/3<R/4$.

The ideal phases $u_i$ form a full uniform grid. The left Riemann sum of $3^{1-u}$ differs from its integral by at most $2/n$. Consequently
$$
 \frac1n\sum_i c_i\le e^{\lambda}\left(\frac2{\ln3}+\frac2n\right)<1.8206.
$$
The certificate checks a slightly looser bound using $1/(1-\lambda)$ and $3/n$. Now $3mR=\sum_i c_i-E$. Thus
$$
 \frac{m\lambda}{n}<\frac{1.8206-65/248}{12}=\frac{7549}{58125}.
$$

## 5. General periods using short windows

Return to arbitrary $n\ge2^{125}$. Use the actual phase $\theta_i=\{\log_3(x_i/m)\}$ and shell $h_i=\lfloor\log_3(x_i/m)\rfloor$. Retain the definitions of $c_i,w_i,W_i,W,J,E,R$. Write $p_*=\log_3 2$, reserving $p_0$ for the fixed rational $s/n$ from the pair in section 1. No approximation by the new cycle's odd density is needed.

**Mean phase weight.** Distinct inputs give $\lambda\le(1+\ln n)/3$ by comparison with the harmonic sum. Apply the cyclic discrepancy bound (2) in [the phase estimate](Phase-reciprocal-budget.md) with $a=79335$, $q=125743$, $|p_*-a/q|<1/q^2$. The bound decreases with $n$.
$$
 D_n\le 4/q + 2q(1+\ln n)/(3n\ln3)<35\cdot10^{-6}.
$$
The monotone function $3^{1-\theta}$ has total variation 2 on $[0,1]$, so its average is at most $2/\ln3+2D_n<1.82055$. By section 4, $m\lambda/n\le(\sum_i c_i-E)/(12n)<0.15176$. Thus either hypothesis in the restriction gives $m\le 2\cdot10^{37}n$.

**Counting multiplicity.** Partition the starting phase by the same cuts as in section 2 with $p_*$ in place of $p$. Their order, the floor values $\lfloor dp_*\rfloor$ for $|d|\le k$, and the comparisons of left endpoint phases with $p_*$ all match the fixed rational calculation at $p_0$. Indeed $0<p_*-p_0<10^{-75}$, whereas distinct rational cuts are separated by at least the reciprocal of the section 1 period. Equalities at the threshold have the form $\{(j-t)p_*\}=p_*$ with $j=t+1$, and hold in both calculations. The width remains below $0.0086$.

At a fixed starting cell and shell $h\le2$, the actual inputs occupy an interval of diameter at most $27m(0.0086)\ln3<0.256m$. Hence at most
$$
 U=1+\left\lfloor 0.256m/2^k\right\rfloor \le n/2^{125}
$$
can have the same parity word, by the separation argument of section 2. To see the inequality put $y=n/2^{125}\ge1$. The expression inside the floor is below $y/2$ by the bound on $m$. For $1\le y<2$ its floor is zero, and for $y\ge2$ use $1+y/2\le y$.

**Discarding windows near cuts.** If $m<2^{40}$, at most $27m$ states lie below $27m$, so $E/n\ge(26/27)(1-27m/n)>65/248$. Otherwise put $\eta=k/(3m)<10^{-9}$. Over $t\le k$ steps the actual logarithm in base 3 equals
$$
 h_i+\theta_i+\sum_{j=0}^{t-1} a_{i+j}-tp_*+\epsilon_{i,t},
 \qquad 0\le\epsilon_{i,t}\le\eta/\ln3.
$$
Discard starts in shells $0,1,2$ whose actual phases are within circular distance $\eta/\ln3$ of any cut. Each such arc has at most two components in $[0,1)$ and their images under $\theta\mapsto m3^{h+\theta}$ have total length at most $54m\eta=18k$, by the derivative bound. Hence at most $B=3(k+1)(18k+2)$ distinct inputs are discarded.

**Reusing the transfer.** For each retained start there is no wrap caused by the error at any of $t=0,\ldots,k$. The exact shell transitions of section 2 apply with initial phase $\theta_i$ and rotation $p_*$. For the right endpoint indexed by $j$,
$$
 c_{i+t}\ge e^{-\eta}3^{\{(t-j)p_*\}}
 \ge (1-10^{-9}) b_{t-j}.
$$
Here $3^{p_*}=2$ and $b$ is the same rational lower weight used in section 2 at $p_0$. Write $r=1-10^{-9}$. The same certificate, applied to the rescaled costs, gives
$$
 \sum_{\text{retained }i}2^{-W_i/r}< U\,2^{60}\le n\,2^{-65}.
$$
There are $M\ge n-J-B$ retained starts. As in section 3, Jensen gives $kW\ge r(65n-67(J+B))$. For $M=0$ this follows directly from $W\ge0$. Since $8/27>67/248$,
$$
 E/n\ \ge\ \frac{r}{248}\left(65-\frac{67B}{n}\right)
 >65/248-10^{-9}>0.262.
$$
The excursion claim follows from $E\le3\#\{i:x_i\ge3m\}$. Substituting the mean $1.82055$ and this lower bound on $E/n$ in the reciprocal inequality proves the stated coefficient.

This is a necessary condition. A cycle obeying it could still exist. In particular the calculation does not settle cycles outside the stated range, escaping orbits, or an improved published period cutoff. The certificate checks rational constants and a finite transfer calculation. The proof is on paper and has not been formalized in Lean.
