# A bounded number of sampled residues separates bounded, nonmerging paths

15 December 2026. Paper argument for the shortened positive integer Collatz map. This strengthens [full-trace recovery](Multi-conflict.md) to sampling at a logarithmic stride. The external input is Evertse's fixed-dimensional inequality. [Exact checks](../experiments/sparse_samples.py) cover the finite identities. This argument is not Lean-verified. No priority claim is made.

## Statement

Fix $0<\alpha<1$ and write $p=\log_3 2$, $c=1-p$. Take $H^\alpha\le m<H$ an integer, allowing composites. Assume either of the following.

1. $\alpha>c/(1+c)=0.26957728969\ldots$, with only the upper height cap $H$.
2. All states also have a lower bound $H^{1-\delta}$, for fixed $0\le\delta<\alpha$. This allows arbitrarily small fixed $\alpha>0$ in a bounded-ratio shell (choose any $0<\delta<\alpha$).

There are a constant $\kappa>0$ and a positive integer $N$, depending only on the exponents, such that for every sufficiently large $H$ the following holds. Set $k=\lfloor\kappa\log_2 H\rfloor$. Suppose $x,y$ are two positive integer trajectories capped as specified at times $0,\ldots,Nk$. Then
$$
 x_{jk}\equiv y_{jk}\pmod m\quad(0\le j\le N)
 \qquad\Longrightarrow\qquad x_{Nk}=y_{Nk}.
$$
Thus **only $N+1$ sampled residues** are needed to distinguish starting positions in a nonrepeating trajectory, or all phases of a primitive cycle with maximum $H$. For these applications distinct starting positions have distinct final states by distinctness or by bijectivity on the cycle. Different seeds on separate paths might instead merge. For example an odd $x$ and $3x+1$ merge after one step, with equal initial residues modulo $2x+1$.

We make no assumption that shifted heights are polynomially bounded in the index or period. The theorem gives a constant sample count with an ineffective onset. Each sample may carry order $\log H$ bits. This is not an information cost below the number needed to encode a state, and the assertion alone excludes no cycle or escape.

## 1. Mismatch blocks

Suppose the conclusion fails. The two paths then differ at each time. Call a $k$-step block a mismatch if its two parity words differ. The affine map of any word is
$$
 F_w(v)=\frac{A v+W}{2^k},\qquad A=3^{\#\mathrm{ones}},\qquad 0\le W\le 3^k-2^k.
$$
Let $M=3^k$ and choose $\kappa$ small enough that $M<m$. At a mismatch starting at time $i$, subtract the two affine formulas modulo $m$ using the congruences at both sampled endpoints. The two slopes $A,A'$ differ. Otherwise $W-W'$ is divisible by $m$, hence zero, and equal affine data determine the same parity word by the dyadic coding bijection. Thus with the sign chosen for $b>0$,
$$
 (b,a)=\pm(A-A',W-W'),\qquad
 1\le b<M,\quad |a|<M,\quad
 m\mid bx_i+a,\quad m\mid by_i+a.
\tag{1}
$$
The rational number $-a/b$ is the exact intersection of the two block maps.

Let $d=\lceil\log_2(H/m)\rceil$. Any consecutive $\lceil d/k\rceil$ blocks must include a mismatch. Indeed, if $l\ge d$ steps have the same parity word, the starting difference is divisible by $2^l$. For odd $m$ the sampled start congruence then gives divisibility by $m2^l\ge H$, impossible. For arbitrary $m$, use the end congruence as well. Write the initial difference as $2^l w$ and the terminal difference as $3^s w$. Then $m$ divides both and therefore divides $w$. This proves the assertion for all $m$.

Fix a positive multiple $g$ of three, to be chosen later. Take $N=(g+1)\lceil4/\kappa\rceil$, sufficient since $k\ge(\kappa/2)\log_2 H$ for large $H$ and $d\le2\log_2 H$. Choose the first $g+1$ mismatches. Write $i_0<\cdots<i_g$ for their start times, $t_j=i_{j+1}-i_j$, $T=i_g-i_0$, and $b_j,a_j$ for (1). In particular $t_j\ge k$ and $T=O_{\kappa,g}(\log H)$. Between the end of each selected mismatch block and the next mismatch there are only matching blocks.

## 2. A path with controlled signed corrections

Orient the paths so $x_{i_0}>y_{i_0}$. At a matching step, the ratio $y/x$ after the step is at most the larger of its old value and one, since the branches coincide. At any step the ratio can grow by at most four, since each positive input goes to between half and twice its value. There are at most $gk$ steps in the mismatch blocks before $i_g$. Hence $y\le4^{gk}x$ throughout this interval. At each sample the states differ by at least $m$, so $x\ge m4^{-gk}$ there. Between samples,
$$
 x\ge L=m4^{-gk}2^{-k}.
\tag{2}
$$
We take $\kappa(\log_2 3+2g+1)<\alpha$, ensuring $M/L$ tends to zero by a fixed power of $H$.

Let $z_j=b_j x_{i_j}+a_j$, $Y_j=z_j/m$. These are positive integers for large $H$. For the entire gap $j$, let $2^{t_j}x_{i_{j+1}}=P_j x_{i_j}+W_j$, with $P_j$ a power of three. Then
$$
\begin{split}
 2^{t_j} b_j Y_{j+1}&=P_j b_{j+1}Y_j+r_j,\\
 m r_j&=b_j b_{j+1} W_j+2^{t_j} b_j a_{j+1}-P_j b_{j+1}a_j.
\end{split}
\tag{3}
$$
Here $r_j$ is a signed integer. Put $e_j=r_j/(P_j b_{j+1}Y_j)$. The multiplicative trajectory identity gives
$$
 0\le \frac{W_j}{P_j x_{i_j}}
 \le \exp(t_j/(3L))-1,\qquad
 \frac{2^{t_j}}{P_j x_{i_j}}
 =\frac{1+W_j/(P_j x_{i_j})}{x_{i_{j+1}}}.
$$
Since $z_j\ge b_j x_{i_j}/2$, (3) yields $|e_j|\ll(t_j+M)/L=o(1)$ uniformly.

## 3. Two independent bounds on the carry sizes

In case 1 let $s$ count ones in the matching portion of the gap after the initial $k$ steps. Differences at both endpoints of that portion are multiples of $m$. The same argument as in Section 1 writes them as $2^{t_j-k}m u$ and $3^s m u$ with nonzero integer $u$. Thus $3^s<H/m$. There are at most $s+k$ odd steps in the whole gap. In the affine carry each coefficient of $2^h$ is at most $3^{\min(s+k,t_j-1-h)}$. The two geometric series give
$$
 W_j/2^{t_j}\le 2\cdot3^{c(s+k)},\qquad
 P_j/2^{t_j}\le 3^{c(s+k)}.
$$
For the second inequality use $P_j=3^v$ with $v\le \min(s+k,t_j)$. Therefore
$$
 |r_j|/2^{t_j}\le 4 M^{2+c}(H/m)^c/m.
$$

In case 2, each product of multiplicative step factors in a suffix is at most the actual ratio of its endpoint to its starting height, hence at most $H^\delta$. Expanding the carry step by step gives $W_j/2^{t_j}\le t_j H^\delta/2$ and $P_j/2^{t_j}\le H^\delta$. This gives the bound $M^2(t_j+2)H^\delta/m$ for $|r_j|/2^{t_j}$.

In either case write $\Delta=\alpha-c(1-\alpha)>0$ in case 1, or $\Delta=\alpha-\delta>0$ in case 2. We have
$$
 |r_j|/2^{t_j}\ll M^{2+c}(\log H)H^{-\Delta}.
\tag{4}
$$

## 4. Zero carries cannot persist

Write $u_j=-a_j/b_j$. A zero in (3) means exactly $u_{j+1}=(P_j u_j+W_j)/2^{t_j}$ on the $x$ word. At the beginning of this gap, the first $k$-step map and the other path's $k$-step map agree at $u_j$ by (1). Their common output necessarily has even reduced denominator. If $u_j$ already has even denominator, each step doubles its two-part because the numerator multiplier is odd. Otherwise, an output with odd denominator would require $A u_j+W\equiv0\bmod 2^k$ for both words in the ring of rationals with odd denominators. This determines the unique admissible word of the input residue, contradicting the mismatch.

Every subsequent step applied to a rational with even reduced denominator doubles its two-part. Three consecutive zero carries would therefore give a rational $u_{j+3}$ with denominator at least $2^{1+2k}>3^k$, whereas it has denominator at most $b_{j+3}<M$. At least $g/3$ of the quotients are nonzero.

## 5. The global integer inequality

Write $D_j=i_j-i_0$, $U=\prod_{h=0}^g b_h$. Multiplying (3) through the gaps yields the integer sum
$$
\begin{split}
 v_0&=\left(\prod_{j<g}P_j\right)(U/b_0)Y_0,\\
 v_{j+1}&=2^{D_j}\left(\prod_{j<h<g}P_h\right)
       \frac{U}{b_j b_{j+1}}r_j,\\
 \sum_{j=0}^{g}v_j&=2^T(U/b_g)Y_g.
\end{split}
$$
Indeed $v_{j+1}/v_0=e_j\prod_{h<j}(1+e_h)$. Thus $v_0>\sum_{j\ge1}|v_j|$ for sufficiently large $H$, since $g$ is fixed. Remove zero entries and recursively discard any nonempty vanishing subsums. The leading term stays, the sum stays, and the remaining entries, indexed by $J$, have no nonempty zero subsum. All entries have polynomial size in $H$ for fixed $g,\kappa$.

Use J.-H. Evertse, [On sums of S-units and linear recurrences](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf), *Compositio Math.* **53** (1984), 225–244, Theorem 2, p. 228, inequality (14). With $K=\mathbb Q$, $S=\{\infty,2,3\}$ and the subset of places $\{2\}$, for each $\epsilon>0$,
$$
 H^{-\epsilon}\ll_{g,\kappa,\epsilon}
 \frac{|\sum_{h\in J}v_h|_2}{\max_{h\in J}|v_h|_2}
 \prod_{h\in J} |v_h|\,|v_h|_2\,|v_h|_3.
$$
Choose the theorem's exponent smaller by the fixed polynomial height exponent. There are finitely many possible dimensions. If only one summand survives, the displayed inequality follows directly since removing the powers of two and three leaves a nonzero integer in absolute value. Bound the denominator below by $|v_0|_2$, which cancels the corresponding factor in the product. The sum contributes at most $2^{-T}$. All displayed powers of three and explicit powers of two in the other terms disappear in the product. Restore omitted **nonzero** terms using their coefficient upper bounds, which are integers at least one. Omitting zero terms costs nothing, as we may discard their factors $2^{-t_j}\le1$ from $2^{-T}$. Consequently
$$
\begin{split}
 H^{-\epsilon}
 &\ll  (H/m) M^{g^2+1}
      \prod_{j:r_j\ne0}\frac{|r_j|}{2^{t_j}}\\
 &\ll H^{1-\alpha-g\Delta/3}
       M^{g^2+1+(2+c)g}(\log H)^g.
\end{split}
$$
In the first line $(U/b_0)Y_0\le 2(H/m) M^{g+1}$, and $U/(b_j b_{j+1})\le M^{g-1}$. In the second line we used (4) and Section 4.

Choose $g$ divisible by three with $g\Delta/3>1-\alpha$. Then choose $\kappa>0$ so small that the condition in (2) holds and
$$
 \kappa(\log_2 3)(g^2+1+(2+c)g)<g\Delta/3-(1-\alpha).
$$
Take $\epsilon$ smaller than the remaining gap. The last inequality is impossible for large $H$, proving the result.

## Checks and scope

Run `python3 experiments/sparse_samples.py` with assertions enabled. The script checks 141,664 intersections of unequal-slope block maps through length nine, 12,697 mismatching blocks on randomly generated pairs, 500 full signed telescoping chains including two targeted CRT examples, 521 nonzero carries, one negative quotient and one zero carry (the negative quotient is included in the nonzero count). The longest chain had three gaps. The finite tests check arithmetic identities and examples of both exceptional signs. They do not verify the Diophantine estimate, the asymptotic onset, or all admissible trajectories.

Compared with a full trace of logarithmic length, the sampled label uses a bounded number of coordinates. A small number of residues can still encode the full state. One would need a further independent restriction on their joint law to deduce an exclusion. Neither the existence of nontrivial cycles nor the possibility of escape is decided here.

