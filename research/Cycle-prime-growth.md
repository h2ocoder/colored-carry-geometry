# How many primes must a single cycle use that a given state misses?

[Earlier frequency bound](Cycle-unrestricted-primes.md) · [Rank estimate](Multiplicative-rank.md) · [Arithmetic checks](../experiments/cycle_prime_growth.py)

All logs here are natural. Let the distinct odd states of a positive
integer cycle satisfy
$$
  2^{e_i}x_{i+1}=a x_i+\sigma,\qquad
  e_i\ge1,\quad a\ge3\text{ fixed and odd},\quad \sigma=\pm1.
$$
Write $s$ for their number, $N=\sum e_i$, $M=\max x_i$,
$B=\ln M$ and $P=\prod_i x_i$. Write $\operatorname{supp}(u)$ for
the set of primes dividing $u$, and $W(u,S)$ for the part of $u$
supported outside a prime set $S$.

**Theorem 1.** Set $K_a=2/\ln(a^2/2)$. For any fixed
$0\le\lambda<K_a$ and $0\le\eta<K_a-\lambda$, there is a constant
$c>0$ such that, for all sufficiently large $M$,
$$
 \boxed{\quad\ln W(P,\operatorname{supp}(z)\cup S)\ge cB^2\quad}
 \quad (1\le z\le M^\lambda,\quad |S|\le\eta B/\ln B).             \tag{1}
$$
This holds even if $P$ is restricted to a short segment immediately
before the maximum. The target $z$ can be any integer in its stated
range. In particular
$$
 \#\{p:p\mid P,\ p\nmid z\}\ \ge (K_a-\lambda-o(1))\frac{\ln M}{\ln\ln M}.
$$

| Map | $K_a$ to four decimal places | Consequence |
|---|---:|---|
| $3x\pm1$ | 1.3297 | Every cycle state misses at least $(0.3297-o(1))B/\ln B$ primes used by the cycle. |
| $5x\pm1$ | 0.7919 | A positive lower bound of this order holds for every $z\le M^{0.79}$. |
| $7x\pm1$ | 0.6253 | It holds for every $z\le M^{0.625}$. |

Taking $z=1$ gives $\omega(P)\ge(K_a-o(1))B/\ln B$.
The change at $a=5$ is a limit of the estimate, with no claim that
the underlying behavior changes there. No upper bound on height
relative to period is imposed.

## 1. The last ascent

Put $m=\min x_i$. Multiplying the step ratios gives
$$
 0<|N\ln2-s\ln a|
 =\left|\sum_i\ln(1+\sigma/(a x_i))\right|\le s/((a-1)m).
$$
The left side is at least $1/\max(2^N,a^s)\ge(a+1)^{-s}$,
using the distinct integers $2^N,a^s$ and the upper bound on each
ratio. Each odd step increases size by a factor at most $(a+1)/2$.
Thus $B=O_a(s)$. Conversely $M\ge2s-1$, by distinctness.

For a small fixed $\epsilon>0$, take the $L=\lfloor\epsilon B\rfloor$
odd states immediately preceding $M$, so $L<s$. Call this interval $I$
and the product over it $P_I$. Put $b=\ln((a+1)/2)$.
Every state in $I$ satisfies $\ln x_i\ge B-bL$, so if $b\epsilon<1$,
$$
 E\ln 2:=\sum_{i\in I}e_i\ln 2\le L\ln a+o(1).
$$
Indeed, the log ratio from the first state to the maximum is
nonnegative and the sum of the correction terms is $O_a(L e^{-B+bL})$.

For two states at distance $d$ in $I$, write $E_j$ for the sum of
the first $j$ exponents between them, $E_0=0$. Iteration gives
$$
 2^{E_d}x_{i+d}=a^dx_i+\sigma C_{i,d},\qquad
 C_{i,d}=\sum_{j=0}^{d-1}a^{d-1-j}2^{E_j}.
$$
The common divisor of the endpoints divides $C_{i,d}$. Since
$E_j-j\le E_d-d$ and $\sum_{j<d}a^{d-1-j}2^j=(a^d-2^d)/(a-2)$,
$$
 \ln C_{i,d}\le d\ln a+(E_d-d)\ln 2.                         \tag{2}
$$

## 2. Counting low powers together buys a factor of two

For any prime set $F$ of size $f=O(B/\ln B)$ put
$u_{ip}=v_p(x_i)\ln p$. We claim that
$$
 \frac{1}{L}\sum_{i\in I}\sum_{p\in F}u_{ip}
 \le \frac{\ln(a^2/2)}{2}\,f\ln B+o(B).                     \tag{3}
$$
All error terms here are uniform over the sets in the stated range.

For the low powers take $T=\sqrt B/\ln B$ and split $I$ into
consecutive blocks of at most $q=\lceil T\rceil$ positions, filling
all but the last. At a threshold $0<t\le T$ mark the positions
with $u_{ip}\ge t$. In one block $n$ marks cost at most
$1+\binom n2$. Integrating this count and summing over primes gives
$$
 \sum_{i\in I}\sum_{p\in F}\min(T,u_{ip})
 \le \lceil L/q\rceil fT+
 \sum_{\text{blocks}}\sum_{i<j\text{ in block}}\ln\gcd(x_i,x_j).
$$
Each pair contributes at most the cost (2) along its interval.
Each step is charged for at most $q^2$ pairs. Hence the double
sum is at most $q^2(L\ln a+(E-L)\ln2)=O_a(q^2L)$.
Dividing by $L$ makes the entire bound $O_a(f+q^2)=o(B)$.

For the high powers, fix $p$ and $t>T$. Between each two successive
marks (2) costs at least $t$. Those intervals have disjoint steps,
so the number of marks is at most
$$
 1+\frac{L\ln a+(E-L)\ln2}{t}
 \le 1+\frac{L\ln(a^2/2)+o(1)}{t}.
$$
Integrating from $T$ to $B$ and summing over $F$ proves (3), since
$fB/L=o(B)$ and $\ln(B/T)=\tfrac12\ln B+\ln\ln B$.

Finally, $\omega(z)\le(\lambda+o(1))B/\ln B$ uniformly for
$z\le M^\lambda$, by $\omega(z)!\le z$ and integration of $\ln t$.
Use (3) with $F=\operatorname{supp}(z)\cup S$. Subtracting from the
total log size gives
$$
 \frac{\ln W(P_I,F)}{LB}\ge
 1-b\epsilon-\frac{\lambda+\eta}{K_a}-o(1).
$$
Choose $\epsilon$ small enough that this is bounded away from zero.
This proves (1). The low-power estimate is essential here.
Integrating the single-prime bound over the entire range would give
only $K_a/2$, too small to exceed the possible support of a state
even for $3x+1$.

**How many states carry those primes?** One may alternatively take
$L=\lfloor B/\sqrt{\ln B}\rfloor$. In (3) both $q/L=o(1)$
and $fB/L=o(B)$ still hold. For either $3x+1$ or $3x-1$ and every
$z\le M$, this gives
$$
 \frac{\ln W(P_I,\operatorname{supp}(z))}{LB}\ge
 1-\tfrac12\ln(9/2)-o(1).
$$
Each state contributes at most $B$. Thus at least this fraction
(about 24.8% in the limit) of the states in the segment use some
prime absent from $z$. The prime can vary from state to state.

## 3. A complementary estimate in terms of the period

From now on use $3x+1$. For any selection $J$ of $h$ distinct
odd states and a prime set $S$, put $P_J=\prod_{i\in J}x_i$.
Let $r_J(S)$ be the rational rank of the matrix
$(v_p(x_i))_{i\in J,p\in S}$. With $r=r_J(S)$,
$$
 \boxed{\quad
 \ln W(P_J,S)\ge\ln(h!)-C\sqrt{hNr\ln(2+r)}.
 \quad}                                                        \tag{4}
$$
Here $C$ is absolute. To see this, sort $v_i=W(x_i,S)$ in increasing
order $v_{(1)},\ldots,v_{(h)}$. The first $j$ states in this ordering
are in at most $v_{(j)}$ cosets of the multiplicative group generated
by the $S$-parts of the selected states. This group has rank $r$.
The [uniform coset estimate, §7](Multiplicative-rank.md) therefore gives
$$
 \ln v_{(j)}\ge\ln j-C_*\sqrt{Nr\ln(2+r)/j}.
$$
Sum and use $\sum_{j\le h}j^{-1/2}\le2\sqrt h$.
In particular, for $h\ge\delta s$ with fixed $\delta>0$ and
$r=o((\ln s)^2/\ln\ln s)$, the lower bound is
$(1-o(1))h\ln s$. This uses $N\le2s$.

For the full cycle, (1) and (4) together show that **every** odd
state $z$ misses at least
$$
 \gg \max\left\{\frac{\ln M}{\ln\ln M},
                \frac{(\ln s)^2}{\ln\ln s}\right\}
$$
different primes of $P$, for large $s$. Indeed (4) with $S$ the
full support gives the second scale for $\omega(P)$.
By (1), $\omega(P)\ge(K_3-o(1))B/\ln B$ while
$\omega(z)\le(1+o(1))B/\ln B$. Thus at least a fixed fraction
$1-1/K_3-o(1)$ of the support is absent from any one state.

## 4. One set of witnesses for a growing number of turns

Keep $3x+1$. Put $A=2^N$, $Q=3^s$, $D_j=A^j-Q^j$,
$H_R=\operatorname{lcm}_{1\le j\le R}D_j$. For any product $U$
of odd cycle states and target state $z$ define
$$
 \mathcal B_R(U,z)=
 \operatorname{supp}\left(\frac{U}{\gcd(U,zH_R)}\right),
 \qquad
 \ell(U,z)=\operatorname{ord}_{U/\gcd(U,z)}(Q A^{-1}).
$$
The order modulo one is taken to be one. Every odd cycle state
is coprime to six by its incoming equation.

If $U\mid X$ and $X\equiv z\pmod{2^{RN}}$, the first $RN$
shortened steps make the same decisions. At the end of turn
$j\le R$, subtraction from the actual cycle gives
$$
 A^j(T^{jN}(X)-X)=-D_j(X-z)\equiv zD_j\pmod U.
$$
Consequently a prime $p\mid U$ belongs to $\mathcal B_R(U,z)$
**exactly when** the copy fails to return modulo $p^{v_p(U)}$
at every one of those turns. The first successful turn modulo
the whole product, if the word is copied long enough, is
$\ell(U,z)$. These definitions and conclusions about the word
require no single choice of $X$ that works for infinitely many turns.

Fix $h=|J|\ge\delta s$, $\delta>0$, and take $U=P_J$.
One may also omit the target once, using $U=P_J/z$ when $z\in J$
(where membership means the state occurs in the selection). For
$$
 0<c<\sqrt{\frac{2\delta\,\zeta(2)}{\ln 3}},\qquad
 R=\lfloor c\sqrt{\ln s}\rfloor,\qquad
 \zeta(2)=\sum_{k\ge1}k^{-2},
$$
the following hold for sufficiently large $s$.

* For **each** target,
  $r_J(\mathcal B_R(U,z))\gg_{\delta,c}(\ln s)^2/\ln\ln s$.
  In particular there are at least this many distinct prime-power
  witnesses, each failing on **all** $R$ turns.
* Either $\ln\ell(U,z)\gg_{\delta,c}s\ln s$ for **every** target,
  or for all but $O_{\delta,c}(s/\ln\ln s)$ targets there are
  $\gg_{\delta,c}(\ln s)^2/\ln\ln s$ distinct witnesses already
  modulo the **primes themselves** on all those turns.
  Here $J$ is fixed before varying the target.

For instance take $J$ to be all odd states, $U=P/z$, $\delta=1$.
One can also take all the states surviving two shortened steps,
$U=P_J$, $\delta=0.415$ when $m\ge 2^{71}$. The
[copy constructions](Cycle-unrestricted-primes.md) specify which
targets can be reached by products of the corresponding factors.
The word estimates above apply even without such a construction.

### Bounding the price of simultaneous returns

Write $\varphi(d)$ for the count of primitive $d$th roots of unity.
The product over such roots of $(A-\xi Q)$ is a positive integer. To see this,
divide $A^d-Q^d$ by the analogous factors of proper divisors, or
use monic polynomial division before evaluation. Since each $D_j$
is a product of the factors indexed by divisors of $j$,
$$
 \ln H_R\le\ln(A+Q)\sum_{d\le R}\varphi(d).
$$
For completeness, the number of coprime ordered pairs through $R$
is $2\sum_{d\le R}\varphi(d)-1$. By inclusion-exclusion this is
$\sum_{k\le R}\mu(k)\lfloor R/k\rfloor^2$, where $\mu$ is the
Möbius function. Dividing by $R^2$ and bounding the tail by
$\sum_{k>K}k^{-2}$ gives limit $\sum\mu(k)/k^2=1/\zeta(2)$ by
multiplying the absolutely convergent series.
Also $N\ln 2=s\ln 3+O(\ln s)$ since the sum of reciprocals of
$s$ distinct positive integers is $O(\ln s)$. Hence
$$
 \ln H_R\le
 \left(\frac{c^2\ln3}{2\zeta(2)}+o(1)\right)s\ln s.
$$
The leading coefficient is strictly less than $\delta$.
We have $\ln z=O(s)$ by §1. Thus (4) shows that for any $S$ of
rank $r_J(S)\le c_1(\ln s)^2/\ln\ln s$, with $c_1>0$
sufficiently small, a fixed $c_2>0$ satisfies
$$
 \ln W(U,S)\ge\ln(zH_R)+c_2 s\ln s.                         \tag{5}
$$
Omitting $z$ from $P_J$ costs at most another $\ln z$.
For $S=\mathcal B_R(U,z)$ the part outside $S$ divides $zH_R$,
contradicting (5) if the rank were that small.

### Separating the primes from their powers

Put $F=\{p:p\mid P_J,\ p\nmid H_R\}$, independent of $z$.
Every $p\mid U$ outside $F$ divides $H_R$. If $t$ is the order
of $QA^{-1}$ modulo such a prime then $t\le R$, and
$$
 v_p(D_j)=0\ (t\nmid j),\qquad
 v_p(D_{tk})=v_p(D_t)+v_p(k).
$$
Indeed a multiplier prime to $p$ preserves the valuation by the
geometric sum, and raising to the $p$th power increases it by
one by the binomial expansion, since $p$ is odd. For a successful
turn $j$, $U\mid zD_j$. Each positive excess of $v_p(U)$ over
$v_p(zH_R)$ is therefore at most $v_p(j)$. In particular
$$
 \frac{W(U,F)}{\gcd(W(U,F),zH_R)}\ \bigm|\ \ell(U,z).
$$
If $r_J(F)$ is small enough for (5), this proves the large-order
alternative simultaneously for every target.

Otherwise choose $k\asymp_{\delta,c}(\ln s)^2/\ln\ln s$
independent prime columns in $F$. The fraction of all odd states
divisible by $p$ is at most $C/\ln p$. Apply (2) around the
cycle to successive marks, including the closing gap, and use
$N\le2s$. The mean number of chosen primes dividing a target
is therefore $O(k/\ln k)$, by splitting off the primes below
$\sqrt k$. All but $O(s/\ln k)$ targets miss at least half of
the chosen primes. Each missed prime still divides $U$ and divides
none of the $D_j$ for $j\le R$, proving the second alternative.

## 5. When the maximum alone forces simultaneous witnesses

For $3x+1$, take $U=P$ or $P/z$ and fix $0<\eta<K_3-1$.
In (1) choose $\lambda=1$ and let $c_0$ denote its positive
constant. Whenever $\ln H_R<c_0B^2$ there are more than
$\eta B/\ln B$ primes in $\mathcal B_R(U,z)$ **absent from $z$**
for every target. Indeed, if those primes form a smaller set $S$,
then the part of $P$ outside $S\cup\operatorname{supp}(z)$ divides
$H_R$, contradicting (1). As $\ln H_R\le N(\ln 2)R(R+1)/2$,
this includes all $1\le R\le c_3 B/\sqrt s$ for sufficiently
small fixed $c_3>0$ whenever that range is nonempty.

These are necessary conditions and comparisons with products
outside the cycle. The actual state returns exactly. No step
requires the product copying its binary decisions to return.

## 6. A small example of the lifting distinction

For $3x-1$ there is the actual odd cycle
$$
 17\to25\to37\to55\to41\to61\to91\to17.
$$
It has $s=7$, $N=11$ and $v_5(P)=3$. With $z=17$ and $U=P/z$,
the first possible return of a copy modulo $5$, $25$, $125$
is at turn $2$, $10$, $50$, respectively. The order calculation
in §4 works for either sign since the affine constants cancel
on subtraction. Here $D_j$ is negative and one uses $|D_j|$ in
the least common multiple. This example illustrates why a long
failure modulo a prime power need not give the same failure
modulo the prime.

The [standard-library checker](../experiments/cycle_prime_growth.py)
tests 34,006 pair identities and bounds, plus 342 copied-word
cases on seven small cycles across four maps. It also checks the
three orders in this example. These finite tests illustrate the
arithmetic. The growth estimates use the proofs above.

## 7. Repeating any binary word forces linearly many primes

There is a stronger bound when the binary decisions contain a long
exact repetition. Return to arbitrary odd $a\ge3$ and either sign.
Suppose a nonempty word of $h$ odd-step exponents is repeated $L$
times consecutively on a positive integer trajectory. Write
$y_0,\ldots,y_L$ for the states at its boundaries and assume
$y_0\ne y_1$. On a least-period cycle this assumption is automatic
if $0<h<s$. Then
$$
 \boxed{\quad
 \omega(y_0y_1\cdots y_L)\ \ge \frac L4-3-\frac12\ln L .
 \quad}                                                       \tag{6}
$$
The constant is uniform over the word, its length, the multiplier
and the initial height. In particular a cycle with $L$ of order
$\ln M$ must use $\gg\ln M$ primes absent from any given state,
since that state has only $O(\ln M/\ln\ln M)$ distinct primes.

Let $A=2^E$ for the total exponent of the word, $Q=a^h$ and
$C=C_{0,h}$ for its positive affine constant, starting at $y_0$.
The same equation $A y_{j+1}=Qy_j+\sigma C$ holds every time.
Both $A$ and $Q$ are coprime to $C$. Its first summand is odd
and its last is a unit at every prime of $a$. Consequently
$g=\gcd(y_j,C)$ is constant in $j$. Put $u_j=y_j/g$, $V=C/g$.
Then $\gcd(u_j,V)=1$. Let $D=A-Q$ and $K=\ln\max(A,Q)$.
Subtract the fixed point of the affine equation to get
$$
 A(Du_{j+1}-\sigma V)=Q(Du_j-\sigma V),\qquad
 Du_j-\sigma V=w A^{L-j}Q^j                                    \tag{7}
$$
with $w$ a nonzero integer. Indeed $A^L$ divides $Du_0-\sigma V$
by coprimality, and equality to zero would give $y_0=y_1$.

Set $U=\ln|w|$. By (2), $V\le e^{2K}$. For $L\ge2$ we have
$\ln u_j\le U+(L+1)K$, by (7) and $|D|\ge1$.
In the other direction
$|Du_j-\sigma V|\le(|D|+V)u_j\le e^{3K}u_j$.
Thus
$$
 \sum_{j=0}^L\ln u_j
 \ge (L+1)\big(U+(L/2-3)K\big).                               \tag{8}
$$

Let $p$ divide some $u_j$. It is odd. If $p\mid Q$, then
$A u_{j+1}=Q u_j+\sigma V$ and $\gcd(V,Q)=1$ show that
it occurs at the initial state alone. Such a prime contributes
at most $U+(L+1)K$ in total and can be set aside.
For any remaining prime $p$, if $p^k$ divides $u_i$ and $u_{i+d}$,
then iteration gives
$$
 p^k\mid V\frac{A^d-Q^d}{A-Q},\qquad p^k\mid A^d-Q^d.
$$
Put $t=\operatorname{ord}_p(AQ^{-1})$ and $b=v_p(A^t-Q^t)$.
The lifting argument in §4 shows that the marks at level $k$
are spaced by at least $t p^{\max(0,k-b)}$.
The one initial mark allowed per nonempty level costs at most
$\max_j\ln u_j$. All further marks cost at most
$$
 \frac{L\ln p}{t}\left(b+\frac{1}{p-1}\right)
 \le LK\left(1+\frac{1}{p-1}\right),
$$
since $b\ln p\le tK$.

Let $d$ count the primes used by the $u_j$. If $d\ge L$ there
is nothing left to prove. Otherwise $\sum_p1/(p-1)\le1+\ln L$
over these primes. Comparing with (8) yields
$$
 (L+1)\big(U+(L/2-3)K\big)
 \le d\big(U+(2L+1)K\big)+LK(1+\ln L).
$$
Dropping the surplus $(L+1-d)U\ge0$ on the left gives (6)
by division. The case $L=1$ is immediate.
