# What a prime disagreement proves at arbitrary heights

[Related return bounds in narrower ranges](Cycle-prime-closure.md) · [The original question](Cycle-bridge-results.md)

Use the shortened Collatz map $T$ with one halving per step.
Consider a positive integer cycle of least period $N$ with $s$
odd states $x_i$, minimum $m$ and
$$
 2^{e_i} x_{i+1}=3x_i+1,\qquad N=\sum_i e_i.
$$
Assume $m\ge 2^{71}$ and $s\ge256$. There is **no upper
bound on the period, on the maximum, or on their ratio to the
minimum**. The small lower bound on $s$ follows, for example,
from the [period estimates](Cycle-product-band.md).

## 1. What follows for one cycle

**Frequency of a prime power.** For every prime $p\ge5$ and
every positive integer $k$, the fraction of odd visits divisible
by $p^k$ is at most
$$
 \min\left(\frac12,\frac{2.35}{k\log_2 p}\right).
$$
Moreover at least nine different primes divide the product
of all odd states. The bound in §3 grows with the minimum.

**A forced drop from surviving factors.** Take all the odd
states that stay above their starting value for two shortened
steps. Let $A$ be this set and $P_A$ their product. There is a
fixed odd cycle state $z$ outside $A$ with the following
property. For any $L\ge2$ we can multiply $P_A$ by additional
copies of at most two of its factors to get
$$
 X\equiv z\pmod{2^L}.
$$
Thus $X$ first drops at step two even though each of its
individual factors survives step two. If $L\ge6N$, at least
three distinct primes $p\mid P_A$ witness
$$
 T^{rN}(X)\not\equiv X\pmod{p^{v_p(P_A)}}
$$
at each $r=1,\ldots,6$. At $r=1$ at least four primes do so.
The primes may depend on $r$.

**Simultaneous binary and ternary agreement.** Fix a set of
at most four exceptional odd states as specified below. For
every other odd state $z$, let $P_z$ be the product of all
odd states other than $z$. For any $L,K\ge1$ we can multiply
$P_z$ by additional copies of exceptional factors to get
$$
 X\equiv z\pmod{2^L3^K}.
$$
If $L\ge5N$, at each $r=1,\ldots,5$ at least eight distinct primes
$p\mid P_z$ witness
$$
 T^{rN}(X)\not\equiv X\pmod{p^{v_p(P_z)}}.
$$
This second statement does not require the individual
factors to survive step two. In both statements the choice
of $X$ can vary with the requested precision. A failure
modulo a prime power need not be a failure modulo the prime.

## 2. The exact return identity

Let $P$ denote either product, with $P\mid X$ and
$X\equiv z\bmod 2^L$. The two trajectories follow the same
first $L$ decisions, since each step loses one power of two
from the difference. The actual cycle closes. Hence for
$rN\le L$, subtraction gives
$$
 2^{rN}(T^{rN}(X)-z)=3^{rs}(X-z),\qquad
 2^{rN}(T^{rN}(X)-X)\equiv zD_r\pmod P,\quad
 D_r=2^{rN}-3^{rs}>0.                                         \tag{1}
$$
Here $D_r>0$ follows by multiplying the exact step ratios.
For a set $S$ of primes put $W(P,S)=\prod_{p\notin S}p^{v_p(P)}$.
If no prime outside $S$ witnesses a failure, then
$W(P,S)\mid zD_r$. We will bound $W(P,S)$ from below
uniformly even if some states are very high.

## 3. How much can a single prime contribute?

All logarithms below are base two. Put $\alpha=\log 3$,
$B=\log m$. Since $\alpha<1.58497$, the product identity
and the upper bound on any odd-step ratio give
$$
 \alpha<N/s<1.585,\qquad \log z\le B+0.586s,\qquad
 \frac1s\sum_i(e_i-\alpha)_+<0.586 .
$$
For the last assertion use $(e_i-\alpha)_+\le e_i-1$.
For the bound on $z$, start at $m$ and use
$x_{i+1}/x_i\le(3+1/m)/2$.

For a distance $d\ge1$, put $E_j=e_i+\cdots+e_{i+j-1}$,
$E_0=0$. Then
$$
 \gcd(x_i,x_{i+d})\ \mid\
 C_{i,d}=\sum_{j=0}^{d-1} 3^{d-1-j}2^{E_j},
$$
by iterating the odd equations. The log of each summand
is bounded by $(d-1)\alpha+\sum_{h=0}^{d-2}(e_{i+h}-\alpha)_+$.
Fix a prime $p\ge5$ and a threshold $t>0$. Mark the odd
positions $i$ with $v_p(x_i)\log p\ge t$. Let $\rho$ be
the fraction marked. Consecutive odd states are coprime, so
$\rho\le1/2$. If there are any marks, follow the gaps $d$
from each mark to the next, including the cyclic gap. Even
when there is just one mark its gap $d=s$ is allowed.

Both endpoints of each gap contribute the required prime
power. Thus $\log C_{i,d}\ge t$. Sum the upper bounds for
these logarithms. The gaps account for $s$ steps in total,
the sums of positive parts are over disjoint sets, and the
mean gap is $1/\rho$. Concavity of the logarithm gives
$$
 t\rho\le (1-\rho)\alpha+0.586+\rho\log(1/\rho)
 <2.171+\rho\log(1/(3\rho))<2.35.
$$
Indeed the last variable term is at most $1/(3\mathrm e\ln2)$,
using the base of natural logarithms $\mathrm e$. This is
below 0.179 by $\mathrm e>2.71$ and $\ln2>0.693$.

Integrate the fraction of marks from $0$ to $B$.
The two estimates $\rho\le\min(1/2,2.35/t)$ imply
$$
 \frac1s\sum_i\min(B,v_p(x_i)\log p)
 \le 2.35\big(1+\ln(B/4.7)\big)
 < F(B):=8.74+0.034(B-71).
$$
For the last step $\ln(71/4.7)<2.718$ by the first twelve
terms of the exponential series, and $2.35/71<0.034$ bounds
the derivative thereafter. Primes two and three contribute
zero to the odd states.

For a product $P'$ of any $a$ distinct odd states and any
finite set of primes $S$, it follows that
$$
 \boxed{\frac1s\log W(P',S)\ \ge\ (a/s)B-|S|F(B).}             \tag{2}
$$
Indeed each selected state has at least $B$ bits of log
size. Its log contribution outside $S$ is at least $B$
minus the sum of its truncated contributions at primes in $S$.
If any truncation takes effect, the latter lower bound is
nonpositive and hence valid. Sum over the selected states,
bounding the subtracted amounts by their whole-cycle totals.

Taking $t=k\log p$ above proves the frequency assertion.
When $P'$ is the product of all odd states, take $S$ to be
its prime support. Then $W(P',S)=1$, so
$$
 |S|\ge \frac{B}{2.35(1+\ln(B/4.7))}>8 .
$$
The last ratio increases for $B\ge71$ and $71/8.74>8$.

## 4. A drop at step two

The set $A$ consists of exactly the states $3\bmod4$, those
with $e_i=1$. Hence $|A|\ge2s-N>0.415s$.
Using (2) gives
$$
 \begin{aligned}
 0.415B-2F(B)&>B/256+0.586+6\cdot1.585,\\
 0.415B-3F(B)&>B/256+0.586+1.585 .
 \end{aligned}
$$
Both inequalities hold at $B=71$ and have larger slopes on
the left. Thus $W(P_A,S)>z2^{6N}$ for $|S|\le2$, and
$W(P_A,S)>z2^N$ for $|S|\le3$. Apply (1) to get the claimed
numbers of prime powers witnessing each failure.

To construct a copy, the minimum is $3\bmod4$ since otherwise
it drops at step two. Following its initial odd run, there is
a state $q$ with $v_2(q+1)=2$, since each odd step reduces
this valuation by one. Then $q\equiv3\bmod8$ and
$v_2(q^2-1)=3$. Successive squaring raises the valuation by
one, so modulo $2^L$ for $L\ge3$ the powers of $q^2$ run
through all units equal to one modulo eight.

If any state has at least three trailing binary ones, take
such a state $w$. Then $q,w$ have residues $3,7\bmod8$,
which generate all four odd residues there. They therefore
generate every odd residue modulo $2^L$. Choose any state
$z$ outside $A$, which exists since $N>s$.

Otherwise all states in $A$ are $3\bmod8$ and none are
consecutive. Some state must have $e_i=2$, since otherwise
at most half the digits are one and all others are at least
three, contradicting $N<2s$. Choose such a $z$. Then
$z\equiv1\bmod8$, and $z/P_A$ modulo $2^L$ belongs to
the group generated by $q$ in this case too. In either case
use nonnegative exponents, by finiteness of the group.
Reduction covers $L=2$. Every chosen factor is in $A$, and
$X$ has residue one modulo four, as needed.

## 5. Matching nearly every target at two primes

All the states are units modulo six by the incoming equation.
For $n\ge3$ let $G$ be the subgroup they generate modulo
$2^n3^n$. Its order has no prime divisors other than two and
three. The quotient $G/G^2$ has size at most eight and
$G/G^3$ has size at most three. Indeed the size of each
quotient equals the kernel size of the corresponding power
map. Modulo $2^n$ there are at most four square roots of
one, from $(x-1)(x+1)$, and only the trivial cube root.
Modulo $3^n$ the square roots of one are $\pm1$ and a cube
root must equal one modulo $3^{n-1}$ by the binomial formula.

Select at most three states spanning the first vector space
over the two-element field and one spanning the second over
the three-element field. Together they generate $G$. Indeed
the remaining quotient would have both squaring and cubing
surjective, impossible for a nontrivial group of this order.
There are only finitely many such subsets of the cycle.
One is used for unbounded $n$, so it generates at all finite
precisions by reduction. Use that subset as the exceptional
set. For any $z$ outside it, the ratio $z/P_z$ belongs to
the generated group and can be supplied by extra copies of
its members. No occurrence of $z$ is needed.

Apply (2) to the product $P'$ of **all** odd states with
$|S|\le7$. We obtain
$$
 \frac1s\log W(P',S)\ge
 B-7F(B)>
 \frac{2B}{256}+2\cdot0.586+5\cdot1.585 .
$$
As before the last inequality holds for all $B\ge71$.
Thus $W(P',S)>z^2 2^{5N}$. Removing the one factor $z$
costs at most $z$, leaving $W(P_z,S)>zD_r$ through $r=5$.
This proves the eight-prime-power assertion.

## 6. Why a nonreturn is possible

The factor $3^{rs}/2^{rN}$ in (1) is a unit at every prime
dividing either product. It preserves any initial disagreement
at those primes along the shared path. The integers $X$ are
constructed products. Closure requires the return of $z$,
and imposes the affine formula on $X$. These two conditions
are consistent. The [height argument](Cycle-residue-arc.md)
instead compares distinct positions of the actual cycle.
