# Deterministic recovery from a complete modular trace

15 December 2026. This note sharpens the trace-fiber estimate in [Arithmetic tensor observations](Arithmetic-tensor-observations.md). It needs no proven or conjectured prime distribution and applies to composite moduli as well. The finite checks are in [trace_injectivity.py](../experiments/trace_injectivity.py). The general bounds here are paper proofs.

## Setup and results

Use the positive shortened map $T(x)=(3^a x+a)/2$, $a=x\bmod2$. Let $H\ge2$, $\ell=\lceil\log_2 H\rceil$, and $m\ge5$ coprime to 6. For any $V$ different starts $x\in[1,H]$ observe the complete trace
$$
 w_m(x)=(x,T(x),\ldots,T^\ell(x))\bmod m.
$$
Let $M$ count its distinct labels. Distinct paths in this note are compared at the same local time. Some results require their synchronized terminal states to differ, equivalently they have not merged through time $\ell$. This holds on a nonrepeating orbit, or for distinct rotations of a primitive cycle. With distinct inputs and a possibly repeated terminal output on one segment, discard the single possible window ending at that output.

* Always $V-M=O((H/m)(1+\log(H/m)))$ for $m<H$, even allowing mergers.
* With no mergers, all labels are distinct for $m\gg H^{1/(1+p^2)}$, where $p=\log_3 2$. The exponent is about $0.7153$. A pair differing at just one parity bit requires $m=O(H^{1/(1+p)})$, about $H^{0.6132}$.
* If **all states including outputs** are in $[L,U]$ and $W=U-L$, multiple mismatches require $m^{3-p}<4W^{2-p}$ and $m^2\le \ell W(2U+1)/(2L+1)$. A single mismatch requires $m^2 2^{\ell-1}\le W^2$. In particular, for $U=O(H)$ with $U/L=O(1)$ the sufficient threshold is $m\gg\sqrt{H\log H}$.
* There is a finite modulus-sensitive test. Section 4 gives a signed carry count of actual colliding pairs, which can also certify recovery.

The asymptotic threshold constants are sufficient. The one-mismatch exponent is optimal for unrestricted positive pairs, by §5. All height assumptions above concern state values and do not follow from a bound on the initial seed unless stated.

## 1. Only early blindness can branch

Write $x_i=T^i(x)$, $y_i=T^i(y)$. If $x\ne y$ share a trace, their first mismatch of parity occurs at some $t<\ell$. Otherwise $2^\ell\mid x-y$ by the affine parity identity. A shared prefix of length $t$ gives $2^t\mid x-y$. Together with the initial residue this gives
$$
 m2^t\mid x-y,\qquad m2^t\le H-1.
$$
The differing branches and common residues at $t,t+1$ force $m\mid 2x_t+1$. Call such a position blind. For $m\ge H$ the initial residues already separate all starts. Otherwise put $J=\lfloor\log_2((H-1)/m)\rfloor$. For any given trace it suffices to count blind positions among $0,\ldots,J$, since a first disagreement after that is impossible. If there are $b$ such positions, at most $2^b$ of our starts have that trace.

For each fixed $t\le J$, fix the first $t$ parity bits. The input is then in a single dyadic class modulo $2^t$. On this class $2^t x_t=3^s x+c$ with $s$ the prefix odd count and $c$ fixed. Hence blindness imposes a single further class modulo $m$ since $\gcd(m,6)=1$. Counting all $2^t$ prefixes gives at most $2^t(1+\lfloor(H-1)/(m2^t)\rfloor)$ such starts. Each member of a nonsingleton trace fiber is counted for at least one $t$. Thus the total number of starts in nonsingleton fibers is less than
$$
 (J+3)H/m.
$$
This applies simultaneously to every chosen subset of starts. In particular a positive-density subset of the entire height box has $M/V\to1$ whenever $m/\log H\to\infty$. A sufficiently sparse orbit can fall outside that regime.

## 2. Exact shortest blind gap and recovery criterion

Use $z_i=2x_i+1$. Then $2z_{i+1}=3^{a_i}z_i+1$. Define $g(m)$ as the shortest positive return from zero to zero on the directed graph with vertices $\mathbb Z/m$ and edges $z\mapsto(z+1)/2,(3z+1)/2$. An ordinary breadth-first search takes $O(m)$ modular operations. The even map alone is a permutation, so a return exists. Each return word can be lifted to a positive integer by combining its dyadic parity class with $2x+1\equiv0\pmod m$ by CRT. Thus this graph gives the exact shortest gap when the seed height is unrestricted.

For a length-$d$ path between blind positions,
$$
 2^d z_{i+d}=3^S z_i+C,\qquad
 C=\sum_{u=0}^{d-1}2^u3^{\sum_{v=u+1}^{d-1}a_{i+v}}.
$$
Here $m\mid C$ and $0<C\le3^d-2^d$, so $g(m)>\log_3 m$. The clipped fiber bound of §1 becomes $2^{1+\lfloor J/g(m)\rfloor}$. In particular $M\ge V/H^{o(1)}$ as $H,m\to\infty$, even without the nonmerger hypothesis.

Assume from now on that synchronized outputs are distinct. At the first mismatch $t$, set $d$ to the distance to the next mismatch, or $d=\ell-t$ if there is none. The following $d-1$ bits agree, so
$$
 m2^{d-1}\mid x_{t+1}-y_{t+1}\ne0.
$$
Let $U_0=H$, $U_{j+1}=\lfloor(3U_j+1)/2\rfloor$. Both inputs at time $j$ are at most $U_j$, and $U_j+1\le(3/2)^j(H+1)$. Consequently some $0\le t\le J$ must meet at least one of
$$
 m2^{\ell-t-1}\le U_{t+1}-1,\qquad
 (t+g(m)<\ell\ \text{ and }\ m2^{g(m)-1}\le U_{t+1}-1).
$$
Failure of both alternatives for all $t$ certifies singleton traces. One can substitute a lower bound for $g(m)$ and keep the test sufficient.

For one mismatch we obtain $m2^\ell<3^{t+1}(H+1)\le3(H+1)(H/m)^{1/p}$. For two or more, $d>\log_3 m$ gives
$$
 m^{1+p}< 3(H+1)(H/m)^{r},\qquad r=\log_2(3/2)=1/p-1.
$$
These give the exponents in the introduction. A synchronized merger would invalidate the nonzero post-mismatch difference. For example $x=(m-1)/2,y=(3m-1)/2$ for $m\equiv3\pmod4$ coprime to six give $x$ odd, $y$ even and $T(x)=T(y)$ despite $y-x=m$. This family rules out a uniform sublinear threshold in the presence of mergers.

## 3. Bounded trajectories

Suppose all synchronized states through time $\ell$ are in $[L,U]$, and write $W=U-L$. In the single mismatch case multiply $m2^t\le W$ and $m2^{\ell-t-1}\le W$. In the multiple case, let $s$ be the number of odd bits strictly between the first two mismatches. A nonzero integer $b$ satisfies
$$
 x_{t+1}-y_{t+1}=m2^{d-1}b,\qquad
 x_{t+d}-y_{t+d}=m3^s b.
$$
Thus both $2^{d-1}$ and $3^s$ are at most $W/m$. The gap carry is maximal for fixed $s$ when those $s$ odd bits are placed at the end. Indeed each suffix exponent is at most $\min(s,d-1-u)$, simultaneously attained there. Summing the two geometric progressions gives
$$
 m\le C\le 2^{d-s+1}3^s-3^s-2^d
 <4\cdot2^{d-1}(3/2)^s\le4(W/m)^{2-p}.
$$
The [floor-sensitive bound](../lean/ColoredCarry/ShellCrossing.lean) gives $2m(2L+1)\le d\,2^d(2U+1)$. Combine it with $m2^{d-1}\le W$ to obtain $m^2\le dW(2U+1)/(2L+1)$. Only the multiple mismatch argument needs the intervening state bounds. When $U$ is much larger than $H$, one can also keep the original $m2^t<H$ for the first factor in the single mismatch case.

## 4. Signed carry count of colliding pairs

Consider unordered pairs with identical traces and different terminal values, even if other starts may merge. Orient each pair uniquely so $x_t$ is odd and $y_t$ even at the first mismatch. Let $s$ count the ones before $t$, $A=3^s$, and $c$ be the common affine carry there. Set $y-x=m2^t k$ and $x_{t+1}-y_{t+1}=m2^{d-1}b$, where both $k,b$ are nonzero signed integers. The differing branches give the exact equation
$$
 A(3x-y)+2c+2^t=m2^{t+d} b.
$$
For fixed $t,s,d,b$ this determines $c\bmod 3^s$. The carry is a sum of terms $2^{j_i}3^{s-1-i}$, $0\le j_0<\cdots<j_{s-1}<t$. Moving the ones to the end gives $0\le c\le2^{t-s}3^s-2^t$, so at most $2^{t-s}$ choices remain. Given $c,k$ the linear equations determine $x,y$ uniquely. In particular a prefix enumeration of all $2^t$ words is unnecessary for this bound.

Set $K_t=\lfloor(H-1)/(m2^t)\rfloor$ and $B_{tsd}=\lfloor4H3^s/(m2^{t+d})\rfloor$. Then $|k|\le K_t$ and $|b|\le B_{tsd}$ because $|3x-y|\le3H$, $2c+2^t\le2^{t-s+1}3^s$ and $2^t<H/m$. The number of pairs is at most
$$
 \sum_{t=0}^J\sum_{d\in D_t}\sum_{s=0}^t
 4 K_t B_{tsd}\,2^{t-s},
$$
where $D_t$ contains $\ell-t$ and all integers $g(m)\le d<\ell-t$, retaining only $d$ for which $m2^{d-1}\le U_{t+1}-1$. One can enumerate these candidate signed integers and carries, then verify the recovered starts by direct iteration, for an exact search. Dropping the $U$ test and the floors and summing the geometric series gives the simpler bound
$$
 O\!\left(\frac{H^2}{m^2}
 \left(\frac{(3/2)^J}{2^\ell}+2^{-g(m)}\right)\right).
$$
Indeed the summand before the $s$ sum is bounded by $16H^2 m^{-2}2^{-t-d}(3/2)^s$. Summing in $s$ costs at most $3(3/2)^t$, and the multiple-mismatch terms then sum using $\sum_t(3/4)^t$. If $t_0$ is the first feasible $t$ in the multiple case, that term can include the additional factor $(3/4)^{t_0}$. When there are no synchronized mergers, every fiber of size $f$ costs at least $f-1$ such pairs. The resulting bound on $V-M$ can be combined by taking the minimum with §1 and the clipped blindness bound. No independent prime, time, or bit events are needed.

## 5. The one-mismatch exponent is sharp on arbitrary positive starts

For any integer $t\ge2$, put $q=3^t$ and take $d=\lceil\log_2 q\rceil+4$ or $\lceil\log_2 q\rceil+5$, writing $D=2^d$. We can choose between these so there is an odd $m\in[q/2,2q)$ satisfying
$$
 mD\equiv -1\pmod q.
$$
Indeed for the first $d$ choose the unique odd representative $m_0\in[1,2q)$ of $-D^{-1}\bmod q$. If $m_0<q/2$, then $(m_0+q)/2$ lies strictly between $q/2$ and $3q/4$ and is a representative when $D$ doubles. Add $q$ to that representative if it is even. This gives the desired odd $m$, automatically coprime to six.

Set $u=(1+mD)/q$, an odd integer. Choose $j\in\{1,3\}$ with $u-jm\equiv0\pmod4$. Set
$$
 A=(u-jm)/2,\qquad B=(u-3jm)/2.
$$
Then $A$ is even, $B$ is odd, and $0<B<A\le D$ because $D\ge16q$, $m<2q$ and $u>16m$. Take $H=2^tD$ and the two positive starts $x=2^t A-1$, $y=2^t B-1$. Both begin with $t$ odd bits, with differences $3^i2^{t-i}jm$ up to time $t$. At that time $x_t=qA-1$ is odd and $y_t=qB-1$ is even. Directly,
$$
 x_{t+1}-y_{t+1}=\frac{q(3A-B)-1}2=m2^{d-1}.
$$
So the remaining $d-1$ bits agree by dyadic coding, and the state differences remain nonzero multiples of $m$ through output $t+d=\ell$. The entire observed traces coincide, with precisely one mismatch of the parity words. Since $m\asymp q$ and $H\asymp q^{1+p}$, we have $m\asymp H^{1/(1+p)}$.

This attains the one-mismatch exponent up to constants. It also rules out a universal recovery threshold $O(H^\alpha)$ with $\alpha<1/(1+p)$, even for pairs with nonmerging synchronized outputs. This construction allows two independent positive seeds, composite moduli and high excursions. It does not assert that both starts occur on one orbit, that the modulus is prime, or that the same lower bound holds for windows confined to a bounded-ratio shell. The companion [sharp trace theorem](Sharp-trace-exponent.md) proves the matching uniform upper bound for all nonmerging cases, with a smaller exponent for multiple disagreements.

## 6. Finite checks and scope

Run `python3 experiments/trace_injectivity.py` with assertions enabled. The script checks every initial state for $H=16,32,\ldots,2048$ doubling each time, and every $5\le m<\min(H,400)$ coprime to six. It covered 556 height/modulus cases, 501,632 input rows, 7,595 nonsingleton rows and 5,405 colliding pairs. Of those pairs 2,912 merged, 631 had one mismatch without merging, and 1,862 had multiple mismatches without merging. The graph criterion certified the absence of nonmerging collisions in 406 cases, including 83 missed by the elementary $3^d-2^d$ test. The script also checked all 511 explicit sharpness witnesses for $2\le t\le512$. The first uses $H=1024$, $m=11$, $x=559$, $y=427$. All assertions passed.

For example $127,27$ have the same eight-state trace modulo 25 at $H=128$ and remain unmerged. Their only parity mismatch is at position two. Positive seeds can therefore have genuine collisions even when the modulus is larger than $\sqrt H$. These tests are finite and the current bounds on trace labels do not by themselves supply an upper bound on tensor wire cost or rule out escape or cycles.
