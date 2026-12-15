# Where the Matula edge count can peak

15 December 2026. [Matula spectrum](Matula-spectrum.md) ·
[Checks and certificate](../experiments/matula_orbits.py) ·
[Results](../experiments/matula_orbits_results.json)

The prime index gives an exact upper bound for the number of edges in a
Matula tree. **Every finite odd Collatz itinerary can attain that bound
at any one position we choose.** Yet along $N$ distinct consecutive
states of the shortened map, only $O(\sqrt N)$ can attain it, regardless
of the size of the starting integer.

Write $p_i$ for the $i$th prime. The Matula edge count satisfies
$g(1)=0$, $g(mn)=g(m)+g(n)$ and $g(p_i)=1+g(i)$. Put

$$
a=5^{1/3},\qquad c=1/\log a,\qquad
R(n)=n/a^{g(n)},\qquad D(n)=\log_a R(n)=c\log n-g(n).
$$

Logs without a base are natural. The odd map is $U(x)=(3x+1)/2^e$
with $e=v_2(3x+1)$. The shortened map $T$ takes $x$ to $x/2$ for
even $x$ and to $(3x+1)/2$ for odd $x$. One step of $U$ takes $e$
steps of $T$.

## 1. The exact upper envelope

For all positive integers $n$ we have $g(n)\le\lfloor\log_a n\rfloor$.
Equality in the **real** bound $g(n)\le\log_a n$ occurs precisely at
powers of five, including $1$. Indeed $R$ is completely multiplicative,
$R(2),R(3)>1$ and $R(5)=1$. For $i\ge4$,

$$
R(p_i)=R(i)\frac{p_i}{ai}
\ge R(i)\frac{2i-1}{ai}
\ge R(i)\frac7{4a}>R(i).
$$

Induction on $n$ proves the claims.

Every output of $U$ is coprime to six. On this domain we have a complete
description of equality in the **integer** bound.

$$
\boxed{\quad g(n)=\lfloor\log_a n\rfloor
\iff n=5^k u,\quad k\ge0,\quad u\in\{1,7,11,13,23,121\}.\quad}
$$

In fact equality means $R(n)<a$, so each prime factor also has $R(p)<a$.
For $p=p_i\ge7$ this forces $p_i/i<a^2$. The eight unit residues modulo
30 give $\pi(x)\le 8x/30+3$ for $x\ge5$. To see this, count the residues
$1,7,11,13,17,19,23,29$ up to the remainder $r$ of $x$ modulo 30.
Their count is at most $8r/30+1$. Discard 1 and include 2, 3 and 5.
Thus $p_i/i\ge(15/4)(1-3/i)>a^2$ for $i\ge14$.

For $4\le i\le13$, the primes are $7,11,13,17,19,23,29,31,37,41$
with edge counts $3,4,4,4,4,5,5,5,5,5$. Only $7,11,13,23$ qualify.
Among their ratios $R(11)$ is smallest and $R(7)$ is second.
Since $R(11)^2<a<R(11)R(7)$ and $R(11)^3>a$, the only additional
product is $121$. Powers of five leave the ratio unchanged.

## 2. Putting the peak at a chosen position

Fix any $r$ positive exponents $e_0,\ldots,e_{r-1}$ and mark $0\le j\le r$.
There are infinitely many positive odd paths $x_0,\ldots,x_r$ with
$3x_i+1=2^{e_i}x_{i+1}$ such that

$$
x_j=u5^k,\qquad u\in\{1,11,13,23\},
\qquad g(x_j)=\lfloor\log_a x_j\rfloor .
$$

We can keep $u$ fixed and let $k$ grow in an arithmetic progression.
Along it $g(x_j)-g(x_i)\ge c\log k-O(1)$ for every $i\ne j$. Constants
in this estimate may depend on the word. The starting integer is free.
The construction gives no guarantee of a prime start.

**Choosing the residue.** The future exponents impose one odd residue
on $x_j$ modulo $2^{1+\sum_{i=j}^{r-1}e_i}$. Start with $x_r$ odd
and work backwards using $x_i=(2^{e_i}x_{i+1}-1)/3$ modulo the
successive powers of two. For the past, choose $x_0\equiv1\bmod3$
and apply the forward formulas using the inverse of 2. At each step
the factor of 3 determines one more ternary digit. We obtain a unit
class for $x_j$ modulo $3^{j+1}$. This suffices because reversing each
step consumes one factor of 3 and yields an odd integer. Combine the
two conditions by the Chinese remainder theorem, lifting the dyadic
class further if needed, to one unit class modulo $M=2^A3^B$ with
$A\ge3,B=j+1$.

**Filling the class.** Modulo 24 the pairs $\{u,5u\}$ for our four
choices of $u$ are $\{1,5\},\{11,7\},\{13,17\},\{23,19\}$.
Choose $u$ and $\delta\in\{0,1\}$ to match the desired class modulo 24.
Powers of 25 run through every lift of 1 modulo 24 to a unit modulo $M$.
Indeed $v_2(25^{2^t}-1)=3+t$ and $v_3(25^{3^t}-1)=1+t$ by repeated
squaring and cubing. The two orders $2^{A-3}$ and $3^{B-1}$ are coprime
and their product is the number of lifts. Thus $u5^{\delta+2t}$ fills
the desired class periodically. For large $t$ all the resulting
integers on the path are positive.

**The gap.** For some absolute $\kappa>0$,

$$
R(n)\ge 1+\kappa\log\big(n/5^{v_5(n)}\big).
$$

For a prime $p=p_i$ we have $R(p)\ge p/(ai)$. If $i<\sqrt p$ this
exceeds $\sqrt p/a$. Otherwise
[Rosser and Schoenfeld, equation (3.12)](https://doi.org/10.1215/ijm/1255631807)
gives $p>i\log i$, so $R(p)\ge(\log p)/(2a)$. Shrinking $\kappa$
handles the finitely many small primes other than 5 by strict
inequality $R(p)>1$. Multiplying proves the bound.

Every other $x_i$ is an affine function of $x_j$ with positive slope
and nonzero intercept, positive going forward and negative going
backward. Its denominator has only factors 2 and 3. Thus $v_5(x_i)$
is eventually constant and $x_i/x_j$ tends to a positive constant.
The bound gives $R(x_i)\gg k$, while $R(x_j)=R(u)$ is fixed.
Subtracting the two edge counts proves the gap.

The worst ratio among the representatives, $R(23)=23/a^5$, is sharp.
In the word $(1,1,1)$ the first output is 2 modulo 3 and 7 modulo 8,
hence 23 modulo 24. Section 1 forces $u=23$ for an integer peak there.
The path $15\to23\to35\to53$ realizes it. The experiment checks 546
marked words, covering all lengths 1 through 4, all exponents from
1 through 3 and all positions.

## 3. When can two odd peaks be consecutive?

For $x$ coprime to six, the complete list of $x\to U(x)$ attaining the
integer bound at both ends is

$$
1\to1,\quad 5\to1,\quad 7\to11,\quad 13\to5,\quad 23\to35 .
$$

Write $x=5^k u$ as in §1. If $k\ge1$, then $5\nmid U(x)$ and
$U(x)=v$ is in the six-element list. For $e\le2$, $3x+1=2^e v$
gives $x\le161$, hence $k\le3$. For $e\ge3$, reduction modulo 4
gives $u\in\{1,13,121\}$. The conditions $2^e v\equiv1$ modulo
both 3 and 5 leave $v=1,121$ with $e\equiv0\bmod4$, or $v=23$
with $e\equiv1\bmod4$.

In the latter case reduction modulo 8 forces odd $k$ for $u=1,121$.
Modulo 13 the possible values of $3u5^k+1$ are then in
$\{1,3,6,9,12\}$, whereas $23\cdot2^e$ lies in $\{7,8,11\}$.
In the former case $b=2^{e/2}\sqrt v$ is an even integer. The coprime
factors $(b-1)(b+1)=3u5^k$ put the full power of five in one factor.
The other is at most $3u$, so $b\le3u+1$ and $5^k\le3u+2\le365$.
Again $k\le3$. Substituting the six choices of $u$ and $0\le k\le3$
gives precisely the listed pairs.

## 4. A finite certificate for the count of small ratios

We claim

$$
S=\sum_{5\nmid u} R(u)^{-4}\le400,\qquad
\#\{u\ge1\mid 5\nmid u,\ R(u)\le Z\}\le400Z^4 .
$$

The sum runs over positive integers and $Z\ge1$. The second inequality follows by
counting the contribution of each qualifying term. The first uses one
finite computation and an analytic tail bound.

**Finite part.** Put $w_i=R(p_i)^{-4}$. The product of $(1-w_i)^{-1}$
over $i<100000$, $i\ne3$ is less than 180. The following integer
recurrence certifies the rounding direction. Start $B=Q=10^{12}$.
In increasing index order, skipping only $i=3$, put

$$
h=1+g(i),\qquad b=171^{4h},\qquad d=(100^h p_i)^4,\qquad
B\gets\left\lceil\frac{Bd}{d-b}\right\rceil .
$$

At every step $b<d$. Since $a<171/100$, $w_i\le b/d$ and $B/Q$
bounds the running product from above. The final integer is
$179367971616203$. The [experiment](../experiments/matula_orbits.py)
provides the reproducible calculation.

**Tail.** Let $S_X$ denote the sum truncated at $u\le X$. For
$i=5^k u\ge100000$ with $5\nmid u$, Rosser's bound above gives

$$
w_i=R(u)^{-4}(ai/p_i)^4
\le R(u)^{-4}(1.71/\log i)^4<1/1000 .
$$

For fixed $u$, the eligible logarithms start above $11.5$ and
increase by $\log5>1.6$. Bounding the decreasing series by its first
term plus an integral gives

$$
\sum_{k\ge0,\ 5^k u\ge100000} w_{5^k u}
\le R(u)^{-4}\varepsilon,\qquad
\varepsilon=(1.71/11.5)^4\left(1+\frac{11.5}{3\cdot1.6}\right).
$$

Start with $S_1=1$ and assume $S_{X-1}\le400$ for integer $X\ge2$.
Expand the finite Euler product over primes $p_i\le X$, omitting 5.
It contains every term of $S_X$. Every tail index has $u\le i<p_i\le X$,
so the logarithm of its tail product is at most

$$
\frac{1000}{999}\varepsilon S_{X-1}\le
\frac{1000}{999}\varepsilon\cdot400<2/3<\log2 .
$$

Here $-\log(1-w)\le w/(1-w)$. Thus $S_X\le180\cdot2<400$,
closing the induction. Taking the limit proves the claim.

## 5. Uniform sparsity along trajectories and cycles

Take any $N$ consecutive, pairwise distinct states $n_t$ of $T$.
This includes one least period of any positive cycle. Uniformly for
$Z\ge1$,

$$
\#\{0\le t<N\mid R(n_t)\le Z\}\ll \sqrt N\,Z^2,\qquad
\frac1N\sum_{t=0}^{N-1}D(n_t)\ \ge\ \frac14\log_a N-O(1).
$$

**Odd inputs.** Fix an integer $K\ge1$. The count with $v_5(n_t)<K$
is at most $400KZ^4$ by §4 and distinctness. If two odd inputs $x,y$
divisible by $5^K$ occur $d$ shortened steps apart, then

$$
2^d y=3^m x+C,\qquad 0<C\le3^d-2^d,
$$

where $m$ counts odd steps in that segment. Starting from $C=0$,
an even step leaves it unchanged and an odd step at time $i$ updates
it to $3C+2^i$. The first step is odd and taking all steps odd
maximizes $C$. Since $5^K\mid C$, we have $d>K\log_3 5$. This gives
at most $1+N/(K\log_3 5)$ such inputs. For $Z^2\le\sqrt N$ take
$K=\lceil\sqrt N/Z^2\rceil$. For larger $Z$ the trivial bound $N$
suffices.

**Even inputs.** Each state before or at the next odd input $x$
is $2^j x$ for some $j\ge0$. At fixed $j$ each such $x$ occurs at
most once, and its ratio must be at most $Z/R(2)^j$. Apply the odd
bound and sum the geometric series in $R(2)^{-2j}$, omitting thresholds
below 1. A final run ending before its next odd input contributes at
most $1+\log Z/\log R(2)$ additional qualifying states. This proves
the count, including integer peaks by taking $Z=a$.

**Mean.** At a uniformly chosen position let $Y=\log R(n_t)\ge0$
and $L=(\log N)/4$. The count implies
$\Pr(Y\le L-s)\ll e^{-2s}$ for $0\le s\le L$. Integration gives
$\mathbb E[(L-Y)_+]=O(1)$, hence $\mathbb E[D]\ge cL-O(1)$.

These bounds measure separation from the largest possible edge count.
They do not bound the magnitude of the states or imply convergence.
