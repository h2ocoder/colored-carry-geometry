# How much of the actual cycle can divide one return coefficient?

[Exact checks](../experiments/cycle_return_divisors.py) ·
[Quadratic characters](Cycle-actual-primes.md) ·
[The return equation](Cycle-rational-control.md#1-closing-a-word-and-testing-divisibility)

Use a nontrivial positive integer cycle with $s$ odd states, minimum
$m$, and $2^{e_i}x_{i+1}=3x_i+1$. Set $N=\sum e_i$, $D=2^N-3^s$,
$q=2s-N>0$ and $G=\gcd(N,s)$. Logs below are binary unless marked
$\ln$. Write $\alpha=\log 3$, $\beta=\alpha-1$.

## 1. Main result

Choose **any** divisor $g$ of $G$ for which $n=N/g$ and $t=s/g$
are not both even. For instance take $g=G$, or take $g=1$ when
$N$ or $s$ is odd. Put $D_g=2^n-3^t$. For every integer $K\ge1$,
$$
 \boxed{\displaystyle
 \#\{i:x_i\nmid D_g^K\}\ \ge\
 \frac{2s-N}{1+1.806\sqrt{K\log D_g}} .}                    \tag{1}
$$
The count concerns **positions on the returning orbit**.
A counted position has some prime $p$ with
$v_p(x_i)>K v_p(D_g)$. The prime may recur. Since $N<2s$ and
$N/s\le\log(3+1/m)$, the right side for $K=1$ is at least a
constant times $\sqrt{sg}$. There is no size or period cutoff.

For $g=1$ write $C_i=D x_i$ for the affine constant of the full
word rotated to begin at $i$. Then the same count applies to
$C_i\nmid D^{K+1}$. For even $N,s$, the conclusion of (1)
concerns the indicated factor $D_g$ of $D$.

A second result exploits the actual distribution of heights.
For the first two multiples of
$$
 (s_0,N_0)=(72057431991,114208327604)
$$
and $m\ge2^{71}$, **over 12.8%** of all visits require a prime
of odd multiplicity outside $2^{N_0}-3^{s_0}$. In particular,
at $(s_0,N_0)$ at least 9,223,351,295 positions require a prime
outside the full $D$. No maximum height is assumed. These are
conditional tests of specific period pairs.

## 2. Prime powers in one run of ones

Here is the central estimate. In $L$ consecutive odd steps
with all $e_i=1$, at most $1.806\sqrt{\log A}$ of their
**starting** states can divide any specified integer $A\ge1$.
This part needs no cycle. For $A=1$ the count is zero as each
starting state is $3\bmod4$.

Put $Z=\log A>0$. At position $0\le j<L$ the state is
$$
 y_j=2^{L-j}3^j w-1,\qquad w=(y_L+1)/3^L .
$$
The common value $w=(y_0+1)/2^L$ is an even positive integer
by coprimality and oddness of $y_L$. Hence
$\log y_j\ge L+\beta j$.

For each prime power $p^a\mid A$ with $p\ge5$, let $d$ be the
multiplicative order of $3/2$ modulo $p^a$. When $p^a$ occurs
at two positions in the run, the distance is a multiple of $d$
because $y_j+1$ advances by multiplication by $3/2$. Let $w_d$
be the sum of $\log p$ over all these powers of order $d$, one
term per positive exponent $a$. Then
$$
 \sum_d w_d\le Z,\qquad w_d\le\log(3^d-2^d)\le\alpha d .
$$
For the second inequality, for each fixed prime the number of
levels in this order class is at most the highest exponent in it,
and that power divides $3^d-2^d$. No state after the initial
one can be divisible by 3. A possible initial 3-part uses only
its single charge in $Z$.

These inequalities imply
$$
 \sum_d w_d/d\le\sqrt{2\alpha Z}.
$$
Indeed put $a_d=w_d/d$ and $S=\sum_d a_d$. A density equal to
$a_d$ on $[d-1,d)$ has total mass $S$ and height at most $\alpha$.
Its first moment is at most $\sum_d d a_d\le Z$. Placing all mass
as far left as possible minimizes the first moment at
$S^2/(2\alpha)$, by comparison with $\alpha$ on $[0,S/\alpha)$.

Each level has at most $1+(L-1)/d$ occurrences. Thus
$$
 \sum_{j=0}^{L-1}\log\gcd(y_j,A)
 \le Z+(L-1)\sqrt{2\alpha Z}.                                  \tag{2}
$$
If $r$ states divide $A$, the left side is at least
$rL+\beta r(r-1)/2$, by using the $r$ earliest possible indices.
Suppose $r\ge k\sqrt Z$ with $k=1.806>\sqrt{2\alpha}$.
The difference between this lower and upper estimate increases
with $L$, so take $L=r$ to bound it from below. There it is
$$
 (1+\beta/2)r^2-r\sqrt{2\alpha Z}-Z
             +\sqrt{2\alpha Z}-\beta r/2 .
$$
To see positivity, the full expression increases for
$r\ge k\sqrt Z$ since $Z\ge1$. At $r=k\sqrt Z$ its quadratic
coefficient in $\sqrt Z$ is positive by
$(1+\beta/2)k-1/k>\sqrt{2\alpha}$, and its linear coefficient
is positive as $\sqrt{2\alpha}>\beta k/2$. The checker certifies
these comparisons. This contradiction proves the run estimate.

## 3. Why the estimate applies on a full turn

Use $c=2^{n\bmod2}3^{t\bmod2}$ and the Jacobi character
$\chi_c(y)=(c/y)$. Every prime of $D_g$ has $\chi_c(p)=1$
since $2^n3^{-t}\equiv1\bmod p$. The
[local character argument](Cycle-actual-primes.md#1-the-character-uses-only-neighboring-binary-decisions)
works for this $g$ since the parity pair is unchanged by dividing
both counts by an odd factor. It selects $b$ runs of ones,
covering at least $q$ one-steps. For $c=2,3$ keep all runs.
For $c=6$ omit singleton runs followed by an exponent at least
three. Each retained run supplies a different negative position.

In fact take any $A$ all of whose prime factors have positive
character. If $E$ counts the states not dividing $A$, then
$b\le E$ by the negative positions. In the retained runs, at
most $1.806b\sqrt{\log A}$ starting states divide $A$ by §2.
All remaining starting positions count toward $E$. Thus
$$
 q\le E+1.806 b\sqrt{\log A}\le E(1+1.806\sqrt{\log A}).
$$
Taking $A=D_g^K$ proves (1). The same argument works for an
LCM of the integers $2^{rn}-3^{rt}$ over any finite set of
positive **odd** $r$, since the prime factors still have positive
character. For a position outside that LCM one fixed prime power
of the state misses every one of the selected integers.

## 4. The height distribution also forces negative positions

Let the $b$ retained runs start at values $v_j$. In a run, the
reciprocal weights $m/x_i$ of the starting states are bounded
in order by $(m/v_j)(2/3)^a$, starting at $a=0$.

Between runs, from the peak through the state before the next
retained run, every step has exponent at least two except for
discarded singletons. On such a singleton $x\to y\to z$ replace
the intermediate value $y$ by $y/2$ in this comparison only.
Then each step of the resulting list contracts by a factor at
most $\lambda=(3+1/m)/4<1$. Indeed $(y/2)/x=(3+1/x)/4$
and $z/(y/2)\le(3+1/y)/4$. The replacements increase reciprocal
weights. Looking backward from the next retained start $v_j$,
the preceding weights are therefore at most
$(m/v_j)\lambda^a$, starting at $a=1$.

Each state has been assigned to exactly one of these two lists
at a retained start. For any threshold $0<z<1$ this proves
$$
 \sum_i m/x_i\le sz+\sum_{j=1}^b F(m/v_j),\qquad
 F(u)=\sum_{a\ge0}(u(2/3)^a-z)_+
             +\sum_{a\ge1}(u\lambda^a-z)_+ .                 \tag{3}
$$
For example summing the untruncated geometric series gives
$s^{-1}\sum m/x_i\le (6+4/(m-1))b/s$. The exact cycle product
gives the lower bound
$$
 s^{-1}\sum m/x_i>3m\mu,\qquad \mu=(N/s)\ln2-\ln3.
$$
Thus the normalized quality of the period approximation itself
forces a frequency of prime witnesses.

## 5. The 12.8% calculation

Take the two pairs in §1, $r=0.128$, $z=0.238$ and use
$\lambda_0=(3+2^{-71})/4$ in place of $\lambda$ in (3).
Write $W=s/G=s_0$. The phases $\phi_i=\{\log(x_i/m)\}$,
starting at $m$, lie within circular distance $s\mu/\ln2$ of
$iN/s\bmod 1$. Indeed the partial sums of the natural-log
corrections and their means both lie in $[0,s\mu]$. The ideal
grid consists of $G$ copies of each of $W$ equally spaced points.
Thus any initial interval of length $a$ contains at most
$s(a+1/W+3s\mu)$ phases, by enlarging both ends.

Suppose $b/s\le r$. Since $m/v_j\le 2^{-\phi_j}$ at its
corresponding position, and $F(2^{-u})$ decreases in $u$,
$$
 \frac1s\sum_{j=1}^b F(m/v_j)
 \le\int_0^r F(2^{-u})\,du+(1/W+3s\mu)F(1).
$$
For each level of this decreasing function the proportion above
it is bounded by the lesser of $r$ and the enlarged initial
interval length. Integrating these bounds gives the display.
On $[0,r]$ exactly the first four terms of each list are positive.
With $P=\sum_{a=0}^3((2/3)^a+\lambda_0^{a+1})$, (3) yields
$$
 3m\mu< z(1-8r)+P\left(\frac{1-2^{-r}}{\ln 2}
                         +\frac1W+3s\mu\right)<0.541 .
$$
But $3\cdot2^{71}\mu>0.54174$. The checker verifies both bounds
using rational intervals, as well as the coefficients of §2
and 1,820 tests of that section on integer paths. Hence $b/s>r$.
Here $c=3$, so every retained run gives a different **peak**
with a prime of odd multiplicity outside $D_g$.

~~~bash
python3 experiments/cycle_return_divisors.py
~~~

The integer return condition is $D\mid C_i$.
An extra prime in $x_i=C_i/D$ is consistent with this equality.
Equations (1)–(3) restrict the quotients on one orbit and do not
by themselves force a missing divisor in $C_i$.
