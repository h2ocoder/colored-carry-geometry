# Prime disagreements and the exact return of a copied word

[Arithmetic certificate](../experiments/cycle_prime_closure.py) · [Power transfer](Cycle-ternary-extension.md) · [The starting question](Cycle-bridge-results.md)

Let $x_i$ be the odd states on a hypothetical positive integer cycle.
Write $2^{e_i}x_{i+1}=3x_i+1$, count $s$ odd states and $N=\sum_i e_i$
halvings in a least period, and put
$$
 m=\min x_i,\qquad H_R=\#\{i:x_i>Rm\},\qquad D=2^N-3^s.
$$
Use $T$ with one halving per step. By multiplying the step ratios
$D>0$. A survivor stays above its own starting value through step
four. A target is a state $z\equiv19\pmod{32}$, which first falls
at step four. In each row below call a state low if it is at most $Rm$.

## Results

Assume $m\ge2^{71}$, $s\le2^{16384}$ and any row of the table.
These are the hypotheses of the [ternary extension](Cycle-ternary-extension.md).

| $R$ | Additional lower bound on $s$ | Allowed $H_R$ | $B$ |
|---:|---:|---:|---:|
| $4$ | None | $\le s/6000$ | $4000$ |
| $9/2$ | $2^{350}$ | $\le s/100000$ | $100000$ |
| $19/4$ | $2^{1000}$ | $\le s/100000$ | $100000$ |
| $24/5$ | $2^{1200}$ | $\le s/100000$ | $100000$ |

**Single base.** There is a fixed low target $z$ with more than
$3s/(8B)$ choices of a low survivor $u$ admitting both properties below.

* For every $L\ge5$, $K\ge2$ there is a positive odd $j$ with
  $u^j\equiv z\bmod 2^L3^K$.
* Some **prime** $p\ge5$ divides $u$ and misses $z$. At every
  $0\le i\le L$, $T^i(u^j)\not\equiv T^i(z)\bmod p$.

This strengthens the earlier prime-power disagreement to a prime
itself. The prime may depend on $u$, and the exponent can change
with the precision.

**Many factors.** Fix *any* low target $z$. From all low survivors
delete at most five. Let $P$ be the product of the remaining distinct
states. Both this set and one of its factors $g$ can be fixed so that,
for every $L,K$ as above, some integer $h\ge0$ gives
$$
 X=P g^{4h}\equiv z\pmod{2^L3^K}.
$$
Regard this as replacing the single factor $g$ by $g^{1+4h}$.
Every individual factor survives four steps while $X$ drops at four.
The following hold.

1. At least **14 distinct primes** divide $P$ and miss $z$. The
   copied path and the cycle disagree at each such prime at all
   shared steps.
2. When $L\ge N$, $T^N(X)$ fails to return to $X$ modulo
   **at least 23 distinct prime powers** $p^{v_p(P)}$, at different
   primes. At least seven of those primes miss $z$.
3. The first possible return to $X$ modulo $P$ after a whole number
   of turns occurs at the order
   $$
    r_0=\operatorname{ord}_{P/\gcd(P,z)}(3^s 2^{-N}).
   $$
   We have $r_0>18$. In fact either at least seven primes dividing
   $P$ divide neither $z$ nor $D$, so the one-turn return already
   fails modulo each of those primes, or
   $$
    \boxed{r_0>2^{N/10}.}
   $$
   A return calculation at $r$ turns requires $L\ge rN$.
   The order describes the copied word, with $h$ allowed to vary
   to supply as many common decisions as needed.

The modulus $P$ includes repeated prime factors when distinct states
share primes. The theorem does not require the auxiliary integer $X$
to be on the cycle. The return test below explains why this distinction
matters.

## 1. What exact closure imposes on a copy

Take any positive integer $Y\equiv z\bmod 2^L$. Equal parities
remove one factor of two from a difference at each step. The two
paths therefore share $L$ decisions. If the first $i\le L$
decisions contain $k_i$ odd ones then
$$
 2^i(T^i(Y)-T^i(z))=3^{k_i}(Y-z).
$$
Every valuation of the difference at a prime $p\ge5$ is preserved.
At $i=rN\le L$, closure **of $z$** gives the exact identity
$$
 2^{rN}(T^{rN}(Y)-Y)=-D_r(Y-z),\qquad D_r=2^{rN}-3^{rs}.      \tag{1}
$$
For a modulus $P\mid Y$ coprime to six,
$\gcd(P,Y-z)=\gcd(P,z)$. Thus (1) gives the claimed order for
a return modulo $P$, and the number of failed prime-power tests
at one turn is
$$
 \omega\left(\frac{P}{\gcd(P,Dz)}\right),
$$
where $\omega$ counts distinct prime factors. In particular one may
apply (1) to $Y=u^j$ and $P=u$ as well. At a prime $p\mid u$
absent from $z$, the valuation of $T^{rN}(u^j)-u^j$ is exactly the
valuation of $D_r$.

## 2. Choosing the bases and factors

By the [earlier counts](Cycle-ternary-extension.md), low targets exist.
Call a low state a generator if it is $11\bmod16$ and is neither
$1$ nor $-1$ modulo nine. It is a survivor. There are more than
$s/B$ generators, and more than $s/B$ low states $11\bmod16$
of each sign modulo three. For some low target $z$, more than
$s/(2B)$ generators have its sign. Indeed if both target signs occur,
take the more numerous generator sign. If only one sign occurs,
apply test M of the earlier counts with that sign, which gives
more than $s/B$ matching generators. Every matching generator
admits the asserted powers, by the lifting proof there.
Section 4 shows fewer than a quarter of these generators can be
supported only on primes of $z$.

Now consider the many-factor statement with an arbitrary low target.
A survivor has $e_i=1$ and $e_{i+1}\le2$, exactly the binary
classes $7,11,15\bmod16$ for these large starts. Since
$$
 \#\{i:e_i=1\}=2s-N+\sum_i\max(0,e_i-2),
$$
and each $e_{i+1}\ge3$ spoils at most one such survivor, the number
of low survivors is at least $2s-N-H_R$. Fix a generator $g$ that
will be kept. Among the factors $7,15\bmod16$, delete one if their
total count is odd. The product now belongs modulo 16 to
$\langle11\rangle=\{1,11,9,3\}$, since an even number of
factors congruent to $-1\bmod8$ gives $1\bmod8$. Delete zero to
three factors $11\bmod16$ to make the product $3\bmod16$.
When at least one deletion is made here its sign can be chosen
to match the product to $z$ modulo three as well. If zero deletions
would give the wrong sign, delete four such factors with combined
sign $-1$. These choices avoid $g$ by the sign counts above.

Consequently $P\equiv z\bmod48$. The powers of $g^4$ generate
all units congruent to one modulo 48 at precision $2^L3^K$ by
the [same lifting argument](Cycle-ternary-extension.md). This gives
$X$ as claimed. Its exceptional factor retains residue $11\bmod16$.

We have $N/s<1.585$ from the product identity,
$\log_2 3<1.584965$ and $m\ge2^{71}$. Also $s\ge2^{36}$
by the [period bounds](Cycle-product-band.md). Thus the number
of factors in $P$ is at least
$$
 2s-N-H_R-5>0.4147s.
$$
In particular $P\ge m^{0.4147s}>5m\cdot 2^{18N}>zD_{18}$,
which also bounds $zD_r$ for $1\le r\le18$. This proves
$r_0>18$ without estimating any prime supports.

## 3. How many primes can be discarded?

Write $t$ for an upper bound on $\omega(z)$ specified in §4.
For any set $S$ of primes at least five put
$$
 W(S)=\prod_{p\notin S} p^{v_p(P)} .
$$
The estimates in §4 give
$$
 \begin{aligned}
 |S|\le\max(29,t+13)&\quad\Longrightarrow\quad W(S)>1,\\
 |S|\le\max(22,t+6)&\quad\Longrightarrow\quad W(S)>2^{1.1N}.
 \end{aligned}                                                     \tag{2}
$$
The first bound forces at least $t+14$ primes dividing $P$, hence
at least 14 absent from $z$. For the second, take $S$ to be the
prime support of $P/\gcd(P,Dz)$. If $|S|\le\max(22,t+6)$ then
$W(S)\mid Dz$, impossible since $Dz<2^{1.1N}$.
Here $z<5m<2^{0.1N}$ follows from $m<4115s^2$ and $s\ge2^{36}$.
Thus at least 23 prime powers fail the one-turn test and at least
seven of their primes miss $z$.

Suppose at most six primes in $P$ divide neither $z$ nor $D$.
Take those primes together with all primes of $z$ for $S$. Then
$W=W(S)$ is coprime to $z$ and every prime in it divides $D$.
A return modulo $P$ at $r$ turns requires $W\mid D_r$. For each
odd prime $p\mid D$,
$$
 v_p(D_r)=v_p(D)+v_p(r).
$$
Indeed raising the two units $2^N,3^s$ to a power prime to $p$
preserves the valuation of their difference by factoring. A $p$th
power adds one by the binomial expansion. Consequently
$W/\gcd(W,D)\mid r$. Now (2) gives $r\ge W/D>2^{N/10}$.

## 4. Counting inputs with restricted prime support

### Small periods

For $s\le2^{130}$ only the first row applies. Use the 162 intervals
from the [height bound](Cycle-height-exclusion.md) with lower endpoint
$b$ and upper bound $C$ on $m$. They use successive upper neighbors
$a/b$ of $\beta=\log_2(3/2)$ and an upper enclosure $\beta_+$.
In each applicable interval $s\ge b$ and
$$
 m<C=1+\left\lfloor\frac{3b}{8(a-b\beta_+)}\right\rfloor.
$$
Put $U=4C$, and take $t$ largest with the product of the first $t$
primes starting at five at most $U$. This works since all odd cycle
states are units modulo six.

For $j$ fixed allowed primes at least five, write a low input as
$x=qv$ with $v$ supported on the allowed primes and $q$ coprime to
them. Fix $q$. Given the exponents of the last $j-1$ primes in
increasing order, the exponent of the first prime has at most
one choice, since $x\in[m,4m]$. Replace the last $j-1$ primes
by primes $p_2,\ldots,p_j$ with $p_1=5,p_2=7,\ldots$ in
increasing order. This can only lower the cost in size.

Set $w(n)=\lfloor64\log_2 n\rfloor$ by the bit length of $n^{64}$.
Starting with $A_1(i)=1$ for $i\ge0$, use
$$
 A_j(i)=A_{j-1}(i)+A_j(i-w(p_j)),\quad A_j(i)=0\text{ for }i<0 .
$$
The number of possibilities at $q$ is at most
$A_j(w(\lfloor U/q\rfloor))$, since the total rounded cost of
the exponents is at most the cost of their product. A smaller
support can always be padded by extra primes for this bound on
the number of $v$ at fixed $q$.

For $j=\max(29,t+13)$ the bound at $q=1$ is below
$F=\lfloor0.4147 b\rfloor$. For $j=\max(22,t+6)$ fill $F$
slots with the cheapest $q$ values first, in order among units
modulo six below 128, respecting the bound at each $q$.
Charge $w(q)$ ticks per slot, or $7\cdot64$ ticks per remaining
slot. This is a lower bound on $64\log_2 W(S)$ for at least
$F$ distinct inputs. The cost exceeds $64\cdot1.1\cdot1.585 b$.
For actual $s\ge b$, the cheapest cost per slot is nondecreasing
in the number of slots. There are at least $0.4147s\ge Fs/b$
slots. Equivalently the fractional fill cost is convex and vanishes
at zero, so its lower bound scales by $s/b$. This proves (2).

For the single-base count, take $k$ least with $2\cdot3^k>3C$.
Use the avoiding word counts $A_T,A_{M0},A_{M1}$ at $k$ from
tests T0, M0, M1 of the [earlier proof](Cycle-ternary-extension.md).
Each word on $k$ odd digits of a low segment determines at most
one occurrence by the spacing $2\cdot3^k$ at the end.
At most $(k+1)s/6000$ windows meet a high state. If both low
target signs occur, test T0 forces a generator in each remaining
nonavoiding window. Each such mark accounts for at most $k-3$
windows because its four digits must fit. If only one sign occurs,
use the appropriate test M. A mark then accounts for at most
$k-2$ windows since the shortest pattern has three digits.
Writing $V=b(1-(k+1)/6000)$, some target has at least
$$
 \min\left(\frac{V-A_T}{2(k-3)},\,
           \frac{V-\max(A_{M0},A_{M1})}{k-2}\right)
$$
matching generators. The bound $A_t(w(U))$ is less than one
quarter of this quantity in each interval.

### Larger periods

Put $J=\log_2 s\ge130$. By the [period estimates](Cycle-product-band.md),
$m<4115s^2$, hence all low inputs are below $U=2^{2J+15}$.
The product of the first 16 primes starting at five exceeds
$2^{74}$ and all later primes exceed 64. Thus one may take
$t=\lfloor J/3+7\rfloor$. For a support of size $j\le t+13$,
the number of integers up to $U$ supported on it is at most
$$
 U^{1/4}\prod_{i=1}^{j}(1-p_i^{-1/4})^{-1}
 \le U^{1/4}\,64(3/2)^j
 \le 2^{0.7J+21.75}.
$$
The first inequality weights every eligible integer $v$ by
$(U/v)^{1/4}\ge1$ and sums the geometric series. The checker
bounds the extra factor over $(3/2)^j$ for primes below 81.
All later factors are at most $3/2$.

This upper bound is below $s/2^{17}$ and below $s/(8B)$,
using $J\ge350$ when $B=100000$. It proves the single-base
claim. For (2), at most $32s/2^{17}$ distinct inputs have
outside part $q\le32$ by applying the bound at each $q$.
All remaining inputs contribute at least five bits to
$\log_2 W(S)$, giving more than $1.1N$ bits as required.

Run the prior height, product-band and ternary certificates,
then run the following with assertions enabled.

~~~bash
python3 experiments/cycle_prime_closure.py
~~~

## What the test decides

Equation (1) proves both persistence and eventual modular return,
since $3^s2^{-N}$ is a unit modulo every modulus used here.
The actual cycle state $z$ returns in one turn. The modulus $P$
tracks the separate integer $X$, which can be much larger than
the cycle. Neither the long delay nor the many disagreements
implies that $z$ fails to return. A contradiction based on such
a copy still needs an independent reason that its own modular
return must coincide with that of the cycle.
