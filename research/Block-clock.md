# Equal-length Collatz blocks with equal odd counts

We study primitive positive cycles admitting a cut into $r\ge 2$ blocks of a common length $k$ and a common number $s\ge 1$ of odd steps. The block layouts may occur in any order. All results below concern this restricted class. Primitivity means that the full parity word has least period $rk$, including shifts that cross block boundaries.

Three tests are useful together.

* A width bound locates the part of the denominator that must come from a geometric sum. Individual divisors of the block count impose additional constraints.
* A resultant bound forces a large denominator when all the carries occupy a short arithmetic progression. For $r\ge 3$, it gives a uniform lower bound on the number of steps of that progression in every integral example.
* A height estimate shows that a primitive integral cycle in this class has distinct length-$k$ parity factors at **all** starting positions. In particular, an integral cycle with only two layouts would require $r=2$. That case has an exact denominator formula.

**Update, 21 December 2026.** The [signed sum argument](Block-sums.md) strengthens the uniform span bound (6) to $S>3B^\rho/20$ independently of $\delta$, with $S>B^{(2+\rho)/3}/11$ for $r\ge7$. It also bounds the rank of the tensor on boundary values. A [rescaling](Block-sums.md#equalizing-unequal-blocks) extends these statements to unequal pieces with a discrepancy factor. The original argument below remains independent.

## Setup

Use the shortened map. Write the rational orbit in lowest terms with common denominator $Q>0$. With parity $a=x\bmod 2$, the numerator rule is

$$
  2x'=3^a x+Qa.
$$

For a binary word $u$ of length $l$ containing $b$ ones at zero-based positions $p_0<\cdots<p_{b-1}$, define

$$
 C(u)=\sum_{j=0}^{b-1}3^{b-1-j}2^{p_j}.
$$

Then $2^l x_{\rm out}=3^b x_{\rm in}+Q C(u)$. For the block words $u_i$, put

$$
 c_i=C(u_i),\quad A=3^s,\quad B=2^k,\quad D_0=B-A,\quad
 R_t=\frac{B^t-A^t}{B-A},\quad D=D_0R_r.
$$

Write $w=u_0u_1\cdots u_{r-1}$. A positive cycle requires $D>0$ since $D x_0=Q C(w)>0$. Conversely, for $D>0$ the word determines a rational cycle with

$$
 Q=\frac{D}{\gcd(D,C(w))},\qquad x_0=\frac{C(w)}{\gcd(D,C(w))}.
$$

Indeed, cyclically rotating $w$ by one step changes its carry from $C$ to $C'$ with $2C'=3^a C+Da$. Since $D$ is coprime to 6, the common divisor with $D$ stays fixed and the equation forces the prescribed parity at every step. The rational cycle is integral exactly when $Q=1$. Primitivity forces all numerator states to be distinct.

Let $y_i$ be the boundary numerator before block $i$, with indices read modulo $r$. Then

$$
 By_{i+1}=Ay_i+Qc_i,\qquad
 Dy_i=Q\sum_{j=0}^{r-1}B^jA^{r-1-j}c_{i+j}.                         \tag{1}
$$

Constant carries would give constant boundary states by (1), contrary to primitivity. Define

$$
 G=\gcd_i(c_i-c_0)>0,\qquad S=\frac{\max_i c_i-\min_i c_i}{G},
 \qquad g=\gcd(QG,R_r),\qquad \Gamma=\frac{QG}{g}.
$$

Here $S$ is the span in steps of the largest common spacing $G$. There may be missing values between the endpoints.

## 1. Width and local divisibility

**Proposition.** Every $y_i-y_j$ is divisible by $\Gamma$. Set $U_i=(y_i-y_0)/\Gamma$ and $L=\max U_i-\min U_i$. For $1\le t\le r$ put $h_t=\gcd(g,R_t)$. Then

$$
 gS\ \ge\ D_0 L+2A,\qquad
 L\ \ge\ \left(\frac{r}{\gcd(r,t)}-1\right)h_t.                    \tag{2}
$$

In particular $gS\ge D_0(r-1)+2A$. For $t\mid r$ the integer $g/h_t$ divides both $R_r/R_t$ and $QG/\gcd(QG,R_t)$. If $G\mid R_t$, it divides $Q$.

**Proof.** Subtract two equations (1) for $Dy_i$ and divide the carry differences by $G$. The resulting integer coefficients sum to zero. Since all the weights $B^jA^{r-1-j}$ agree modulo $D_0$, the weighted sum is divisible by $D_0$. Thus $QG\mid R_r(y_i-y_j)$, proving the claim about $\Gamma$.

At the edge entering $y_{\max}$, the preceding state is at most $y_{\max}-\Gamma$. At the edge entering $y_{\min}$, it is at least $y_{\min}+\Gamma$. Subtraction gives $QGS\ge D_0\Gamma L+2A\Gamma$.

Writing $\Delta U_i=U_{i+1}-U_i$, subtraction of consecutive block recurrences gives $B\Delta U_{i+1}\equiv A\Delta U_i\pmod g$. Summing the resulting geometric progression yields

$$
 B^{t-1}(U_{i+t}-U_i)\equiv R_t\Delta U_i\pmod g.
$$

Since $g$ is coprime to $B$, every orbit of the shift by $t$ lies in one residue class modulo $h_t$. This orbit has $r/\gcd(r,t)$ distinct integer values, proving (2). The divisibilities follow prime by prime from $g\mid R_r$ and $g\mid QG$. $\square$

The identity
$$
 g=\gcd(G,R_r)\,\gcd\!\left(Q,\frac{R_r}{\gcd(G,R_r)}\right)
$$
holds even when $G$ and $Q$ share factors. Thus the lower bound in (2) constrains a specific divisor of $Q$.

**Two layouts.** Here $S=1$. An adjacent interchange of 01 and 10 has carry gap $2^j3^v$, with $j$ the earlier position and $v$ the count of ones after the pair. For any two layouts with a gap of this form, $\gcd(G,R_r)=1$ and $Q\ge D_0(r-1)+2A\ge B+A$. More generally, for $r=2$ the exact answer is

$$
 Q=\frac{B-A}{\gcd(B-A,c_0+c_1)}\,
   \frac{B+A}{\gcd(B+A,c_0-c_1)}.                                  \tag{3}
$$

Indeed $C(w)=Ac_0+Bc_1$. Reduce this modulo $B-A$ and $B+A$ and use the coprimality of those two odd numbers.

**A common window, any number of layouts.** Suppose all layouts agree outside a window of length $l$, with $b$ ones inside each window. Removing the common prefix of length $j$ and the common suffix with $v$ ones removes a factor $2^j3^v$ from every carry gap. Thus $G=2^j3^vG'$, with $G'$ the gcd of the local carry gaps. The removed factor is coprime to $R_r$, so $g\le QG'$. The maximal local carry difference is attained by placing all ones first or last. Consequently (2) gives
$$
 B+A\le D_0(r-1)+2A\le gS\le QG'S\le Q(2^{l-b}-1)(3^b-2^b).
$$
In particular, integrality is impossible if
$$
                     l+b\log_2(3/2)\le k.
$$
This covers arbitrary layouts in a window of length at most $\rho k$, where $\rho=\log_3 2$. It also rules out moving a single one across any run of zeros, or a single zero across any run of ones, since the two respective carry gaps inside the window are $2^{l-1}-1$ and $3^{l-1}-2^{l-1}$, both smaller than $B+A$.

**Example.** Take $k=8,s=5,r=6$ with layouts 11100110 and 01001111. The carries are 331 and 1202. The gap is 871, with $\gcd(G,D)=871$ but $\gcd(G,R_6)=67$. The required lower bound on $g$ is 551, forcing $\gcd(Q,R_6/67)\ge 9$. Retaining the full $D$ in place of $R_6$ would miss this test.

**Prime powers.** If $S\le D_0$, (2) implies $g/h_t>1$ for each proper divisor $t\mid r$. Suppose $r=p^a$ for a prime $p$, and take $t=r/p$. Every prime $\ell\mid g/h_t$ satisfies one of the following alternatives.

1. The ratio $B/A$ has order $r$ modulo $\ell$, so $\ell\equiv1\pmod r$.
2. We have $\ell=p\ge5$, $p\mid D_0$ and $p^a\mid QG$.

To see this, the order divides $r$. If it divides $t$, the quotient $R_r/R_t$ reduces to $p A^{t(p-1)}$ modulo $\ell$, so $\ell=p$. The order then divides both $p-1$ and $p^a$, hence equals one. For an odd $p\mid B-A$, the binomial expansion of $(v+(u-v))^p-v^p$ shows $v_p(u^p-v^p)=1+v_p(u-v)$ for units $u,v$ congruent modulo $p$. Iteration gives $v_p(R_t)=a-1$ and $v_p(R_r)=a$. This proves the second alternative. Its contribution to $g/h_t$ is at most $p$. Thus $(p-1)D_0\ge pS$ forces at least one prime of exact order $r$, since (2) gives $g/h_t>(p-1)D_0/S$.

## 2. A resultant test for the reduced denominator

Write $c_i=c_{\min}+G w_i$ and $W(T)=\sum_{i=0}^{r-1}w_iT^i$, so that $0\le w_i\le S$. For $d\mid r$ with $d>1$, call $d$ active when $\Phi_d$ does not divide $W$, where $\Phi_d$ is the cyclotomic polynomial. For any nonempty set of active orders form

$$
 F(T)=\prod_{d\ {\rm selected}}\Phi_d(T),\qquad \nu=\deg F,\qquad
 F_h(B,A)=A^\nu F(B/A).
$$

**Theorem.** With $J=|\operatorname{Res}(F,W)|$,

$$
 \frac{F_h(B,A)}{\gcd(F_h(B,A),GJ)}\ \mid\ Q,\qquad
 1\le J\le \left(\frac{rS}{2\sqrt\nu}\right)^\nu.                  \tag{4}
$$

In particular,
$$
 QG\ \ge\ F(1)\left(\frac{(B+A)\sqrt\nu}{rS}\right)^\nu.            \tag{5}
$$

**Proof.** Equation (1) gives $R_r\mid QG A^{r-1}W(B/A)$. Also $F_h(B,A)\mid R_r$ and $A$ is invertible modulo $R_r$. By the integer polynomial identity for the resultant, $P F+H W=\operatorname{Res}(F,W)$ for some $P,H\in\mathbb Z[T]$. Evaluate at $B/A$ modulo $F_h(B,A)$ and multiply by $QG$. This proves the divisibility in (4). Activity ensures $J\ne0$.

The roots of $F$ are nontrivial $r$-th roots of unity. At such roots one may subtract $S/2$ from every coefficient of $W$ without changing its value. Orthogonality of roots of unity then gives

$$
 \sum_{F(\zeta)=0}|W(\zeta)|^2
 \le r\sum_i(w_i-S/2)^2\le r^2S^2/4.
$$

Since $F$ is monic, $J=\prod_{F(\zeta)=0}|W(\zeta)|$. The arithmetic-geometric mean inequality proves the upper bound in (4). Finally,

$$
 |B-A\zeta|^2=\tfrac14(B+A)^2|1-\zeta|^2
                    +\tfrac14(B-A)^2|1+\zeta|^2.
$$

Multiplication over all roots gives $F_h(B,A)\ge ((B+A)/2)^\nu F(1)$, proving (5). $\square$

**Which orders are active?** Their least common multiple is $r$. Otherwise the discrete Fourier inversion formula would make $(w_i)$ periodic with some proper divisor of $r$ as a period. Such a period would also repeat the $y_i$ by (1). In particular, for a prime power $r=p^a$ one may always take $F=\Phi_r$. In this case
$$
 F_h(B,A)=\frac{R_r}{R_{r/p}}>B^{\varphi(r)}.
$$
Every prime dividing this quotient and exceeding the bound on $J$ survives to its full valuation in $QG$.

**Example with eight blocks.** Choose $k=10,s=6$, layouts 1010110110 and 0001111101. Their carries are 1927 and 5576, so $G=3649\mid R_4$. At $Q=1$ this exceeds the basic width threshold $7D_0+2A=3523$. The local test at $t=4$ needs a divisor of $Q$ exceeding 295 from
$$
 R_8/R_4=B^4+A^4=17\cdot81\,290\,656\,721.
$$
The resultant test forces **the entire product**. Indeed $S=1,\nu=4$ give $J\le16$, both factors are prime and neither divides $G$. This holds for all 240 primitive arrangements.

## 3. A uniform bound on the span of carries

Set $\rho=\log_3 2$ and $\delta=D_0/B$.

**Corollary.** If $r\ge3$ and $Q=1$, then
$$
                  S>\frac{\delta B^\rho}{18}.                  \tag{6}
$$
In particular, even a collection of distinct layouts is excluded if its carries fit in an arithmetic progression of at most $\delta B^\rho/18$ steps.

**Proof.** Use all active orders in (5). Then $\nu\ge2$, as the only nontrivial order with a linear cyclotomic polynomial is 2. We first check $r\le6^{\nu/2}$. Indeed $d\le6^{\varphi(d)/2}$ for every $d\ge2$. For odd prime powers $u\ge3$, $2u\le6^{u/3}\le6^{\varphi(u)/2}$. For powers of two $u\ge4$, $u\le6^{u/4}$. The isolated factor 2 can be absorbed by any odd prime power, or handled directly for $d=2$. On the prime powers with totients at least 2 the sum of the totients is at most their product. This proves the claimed bound for each $d$, and multiplication over active orders bounds their least common multiple.

The maximal possible carry places the ones last, giving
$$
 M=2^{k-s}(3^s-2^s)=B((3/2)^s-1).
$$
Since $s<\rho k$, we get $GS\le M<B^{2-\rho}$. Also (2) implies $r-1<B^{1-\rho}/\delta$. Now (5) yields
$$
 \frac{S}{\delta B^\rho}>
 \frac{B^{(1-\rho)(\nu-2)/(\nu-1)}}{\delta}
 \left(\frac{\sqrt\nu}{r}\right)^{\nu/(\nu-1)}
 \ \ge\
 (r-1)^{(\nu-2)/(\nu-1)}
 \left(\frac{\sqrt\nu}{r}\right)^{\nu/(\nu-1)} .
$$
For $\nu=2$ the last expression is $2/r^2\ge1/18$. For $\nu\ge3$ it is at least $(2/3)\sqrt3\,6^{-3/2}>1/18$, using $r\ge3$ and $r\le6^{\nu/2}$. $\square$

## 4. Heights and repeated factors

Let $M=B((3/2)^s-1)$ as above. At a boundary of maximal height, (1) gives $y_{\max}\le QM/D_0$. For the numerator $x$ after the first $j$ bits of $u_i=uv$, with $a$ ones in the prefix $u$, the two affine identities give

$$
 x=\frac{3^a y_i+QC(u)}{2^j}
  =\frac{2^{k-j}y_{i+1}-QC(v)}{3^{s-a}}.
$$

Thus each expression with its endpoint replaced by $QM/D_0$ bounds $x$ above, and one can use their minimum. A simpler uniform bound follows by observing that an odd step multiplies $x+Q$ by $3/2$ and an even step decreases it. Hence

$$
 x+Q\le Q(3/2)^s(M/D_0+1)
       \le Q(3/2)^{2s}/\delta.                                    \tag{7}
$$

For the dependence on $k$, [J. C. Lagarias, *Ternary expansions of powers of 2*, Lemma 2.2(1), Eq. (2.4)](https://arxiv.org/pdf/math/0512006#page=10) gives
$$
 |\rho-s/k|\ge 1/(1200 k^{14.3}).
$$
If the fraction is unreduced, applying the bound after reduction suffices. Put $v=k\log 2-s\log3\ge\log 3/(1200 k^{13.3})$. Since $1-e^{-v}\ge\min(v,1)/2$, we have $\delta\ge1/(2400k^{13.3})$. Therefore

$$
 y_i+Q<2400Q k^{13.3}2^{(1-\rho)k},
 \qquad x+Q<2400Q k^{13.3}2^{2(1-\rho)k}.                           \tag{8}
$$

This also gives $S>B^\rho/(43200k^{13.3})$ in (6).

If two distinct starting positions have the same next $j$ bits, their nonzero numerator difference is divisible by $2^j$, by subtraction of the two affine maps. This gives a bound on every repeated factor from (8). In particular a repeated aligned block forces
$$
 Q\ge \frac{BD_0}{\max c_i-\min c_i}>\delta B^\rho,
$$
since all boundaries lie in the interval from $Q\min c_i/D_0$ to $Q\max c_i/D_0$ by (1). An unaligned repeated length-$k$ factor forces $Q>\delta B^{2\rho-1}$ by (7).

**Proposition.** In the integral case, every cyclic length-$k$ factor occurs at most once.

For $k\ge1024$, $\rho>5/8$ follows from $2^8>3^5$. Further $2400k^{14}<2^{k/4}$, by checking the left endpoint and noting that $2^{k/4}/k^{14}$ is increasing there and thereafter. Thus (8) implies $x<2^k$. For $1\le k<1024$ the companion script checks the integer cap
$$
 \left\lfloor\frac{3^s(M+D_0)}{2^s D_0}\right\rfloor-1
$$
from (7) at the largest allowed $s$. It increases weakly with $s$, since $M$ and $(3/2)^s$ increase while $D_0$ decreases. The only cases reaching $2^k$ are $(k,s)=(5,3),(8,5)$, with caps 53 and 992 respectively. The script checks the next smaller $s$ in both cases and verifies that every positive numerator through 992 reaches 1 within 113 shortened steps when $Q=1$. Hence in these exceptional cases an integral cycle can contain only 1 and 2. This proves $x<2^k$ in all cases, ruling out a nonzero difference divisible by $2^k$. $\square$

## Reproduction

Run [block_clock.py](../experiments/block_clock.py) with Python 3.9 or newer and assertions enabled. It checks the finite part of the height proof, both displayed examples and the rational cycles for all ordered block lists with $2\le k\le7$, $1\le s<\rho k$, $2\le r\le6$ and $\binom{k}{s}^r\le50000$. It also samples 1,000 larger lists with seed 1729. Lists of smaller least period are discarded. The examples and rational-cycle tests serve as checks on the algebra. Only the explicit small-height verification enters the all-$k$ proof.
