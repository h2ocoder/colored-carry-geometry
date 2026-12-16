# Actual primes that cannot divide the return coefficient

[Arithmetic checks](../experiments/cycle_actual_primes.py) · [Prime growth](Cycle-prime-growth.md)

Take a nontrivial positive integer cycle of least odd period $s$.
Index the odd states cyclically, with minimum $m$ and maximum $M$.
Write
$$
 2^{e_i}x_{i+1}=3x_i+1,\qquad N=\sum_i e_i,\quad
 D=2^N-3^s,\quad q=2s-N,\quad \alpha=\log_2 3.
$$
The incoming step makes all states units modulo six. The product
identity gives $0<D$ and $q>0$ since $m>1$.
Remove the common power of two in the two counts by setting
$$
 h=\min(v_2(N),v_2(s)),\qquad n=N/2^h,\qquad t=s/2^h,
 \qquad D_0=2^n-3^t,\qquad
 c=2^{n\bmod 2}3^{t\bmod 2}.
$$
For $y$ prime to six write $\chi_c(y)=(c/y)$ for the Jacobi symbol.

**Theorem.** At least
$$
 \boxed{\qquad
 \left\lceil\log_\alpha\left(1+
 \frac{(\alpha-1)q}{\log_2(m+1)}\right)\right\rceil
 \qquad}                                                       \tag{1}
$$
distinct states satisfy $\chi_c(x_i)=-1$. One such state is
$M$ or one of the two odd states immediately before it, and is
at least $(2M-1)/3$. Every such state has a prime $p$ of **odd**
multiplicity with $\chi_c(p)=-1$. Each of these primes misses $D_0$.

* If at least one of $N,s$ is odd, **every such prime misses $D$**.
  It even misses $2^{rN}-3^{rs}$ for every odd $r$.
* If both are even, any such prime dividing $D$ must divide
  precisely the factor
  $$
     F_j=2^{2^{j-1}n}+3^{2^{j-1}t},
     \qquad j=v_2(p-1)\le h
  $$
  in $D=D_0F_1\cdots F_h$. All the factors displayed here are
  pairwise coprime. In particular a witness with $p\equiv1\bmod
  2^{h+1}$ misses $D$ in this case too.

The counts are of states. A prime may serve at several positions.
The statement concerns the actual cycle throughout, with no
replacement of a state by another integer.

## 1. The character uses only neighboring binary decisions

The two basic characters obey
$$
 \begin{aligned}
 \chi_3(x_i)&=(-1)^{e_{i-1}+[e_i=1]},\\
 \chi_2(x_i)&=(-1)^{[e_i=1,\ e_{i+1}\ge2]+[e_i\ge3]},\\
 \chi_6(x_i)&=\chi_2(x_i)\chi_3(x_i).
 \end{aligned}                                                 \tag{2}
$$
Here brackets denote indicators. Indeed $x_i\equiv(-1)^{e_{i-1}}$
modulo three, and $x_i\equiv3\bmod4$ exactly for $e_i=1$.
Quadratic reciprocity gives the first formula. For the second,
use the supplementary law for two and the following table obtained
from one or two steps.

| Binary decisions | $x_i\bmod8$ | $\chi_2(x_i)$ |
|---|---:|---:|
| $e_i=e_{i+1}=1$ | 7 | $+1$ |
| $e_i=1$, $e_{i+1}\ge2$ | 3 | $-1$ |
| $e_i=2$ | 1 | $+1$ |
| $e_i\ge3$ | 5 | $-1$ |

A run is a maximal consecutive string of exponents equal to one.
There is at least one run because $N<2s$, and at least one
exponent greater than one because $N>s$.

| $c$ | A state with $\chi_c=-1$ |
|---:|---|
| 2 | Last state in every run |
| 3 | First state after every run |
| 6 | Last state in every run of length at least two, or the state after any singleton run followed by a two |

For $c=6$ discard the singleton runs followed by an exponent
at least three. In all other cases keep every run.
Let $u$ count the ones. The number of discarded ones is at most
$\sum_i(e_i-2)_+=u-q$, so the retained runs cover at least $q$
ones. The indicated positions for distinct retained runs are distinct.

## 2. How many runs and how near the maximum?

Start at $m$, which starts a run since it grows and its predecessor
decreases. In a run of length $k$ starting at $x$, the quantity
$x+1$ is multiplied by $(3/2)^k$. In particular $2^k\mid x+1$,
so $k\le\log_2(x+1)$. The final log of state plus one is at most
$\alpha\log_2(x+1)$. Between retained runs the log cannot increase
overall. Every exponent at least two gives a strict decrease, and
each discarded singleton with its following step gives a value
at most $(9x+5)/16<x$.

Thus the $j$th retained run has length at most
$\alpha^{j-1}\log_2(m+1)$. Summing this geometric progression
over all retained runs proves (1). The same proof also gives
at least $\lceil q/\log_2(M+1)\rceil$ negative states.

Let $x_i=M$. Its predecessor has exponent one and equals
$(2M-1)/3$, while $e_i\ge2$. By (2) the predecessor is negative
for $\chi_2$ and $M$ is negative for $\chi_3$. For $\chi_6$,
$M$ is negative if $e_i=2$. Otherwise its predecessor is negative
when $e_{i-2}$ is odd. If $e_{i-2}$ is even, it must equal two
because $e_{i-2}\ge4$ would put $x_{i-2}$ above $M$. Hence
$$
 x_{i-2}=(8M-7)/9.
$$
The preceding exponent $e_{i-3}$ must be one, since otherwise
$x_{i-3}\ge(32M-37)/27>M$ for $M>7$. The latter bound holds
because all positive odd starts through seven reach one by
direct iteration. Thus $\chi_6(x_{i-2})=-1$, as claimed.

## 3. Which return factors can see the prime?

For any prime $p$ with $\chi_c(p)=-1$ and $p\nmid6$, the unit
$a=2^n3^{-t}\bmod p$ is a quadratic nonresidue. If
$j=v_2(p-1)$ then $v_2(\operatorname{ord}_p(a))=j$ by Euler's
criterion. Hence $a\ne1$, so $p\nmid D_0$. If $p\mid D$ then
$a^{2^h}=1$ and the order is exactly $2^j$ with $j\le h$.
This is equivalent to $a^{2^{j-1}}=-1$, which puts $p$ in
$F_j$. More generally $p\mid2^{rN}-3^{rs}$ requires
$v_2(r)\ge j-h$. The pairwise coprimality follows since
$a^{2^{j-1}}=-1$ rules out $a=1$ and every other such exponent
for any odd prime. No factor contains two or three.

The constants obtained by iterating once around the cycle are
$$
 C_i=\sum_{k=0}^{s-1}3^{s-1-k}2^{e_i+\cdots+e_{i+k-1}}
     =D x_i
$$
with the empty exponent zero. Consecutive states are coprime,
so $\gcd(C_i,C_{i+1})=D$. If $h=0$ and $p$ witnesses a
negative state as above, $v_p(C_i)$ is odd and $p$ is absent
from **both** neighboring constants. For $h>0$, the corresponding
unconditional conclusion applies to $C_i/(F_1\cdots F_h)=D_0 x_i$.
It would be incorrect to infer that $p$ always misses $D$ here.

## 4. When the two counts are even

Suppose $h\ge1$ and put $\chi_{-c}(x)=(-1)^{(x-1)/2}\chi_c(x)$.
Every prime of $F_1=2^n+3^t$ satisfies $\chi_{-c}(p)=+1$,
by reducing $2^n3^{-t}=-1$ modulo that prime. This tests the
opposite factor from $D_0$.

If $x_i\equiv1\bmod4$ and $\chi_c(x_i)=-1$ then
$\chi_{-c}(x_i)=-1$ as well. Therefore either $x_i$ has a
prime outside $D_0F_1$ or it has **two distinct primes congruent
to three modulo four**, one from each of $D_0$ and $F_1$, both
of odd multiplicity. Indeed a negative $\chi_c$ prime in this
pair of factors must come from $F_1$ and a negative $\chi_{-c}$
prime from $D_0$. Each is positive for the other character,
so each is three modulo four. For $h=1$ this is a disjunction
on the full $D$. For $c=3$ the state immediately after every
run meets these hypotheses, including $M$.

For $c=3$ at least $q$ states are negative for $\chi_{-c}$,
since $\chi_{-3}(x_i)=(-1)^{e_{i-1}}$. For $c=6$ there are
at least $q-s/3$ such states. Among the $u$ successors of ones,
the only exceptions for $\chi_{-6}$ have $e_i\ge3$ or are
the last ones of runs of length at least two, by (2).
There are at most $u-q$ of the first kind and $s/3$ of the
second, since each such run with its following exponent
uses at least three positions. These counts give prime
incidences outside $F_1$, independently of the counts outside
$D_0$. A prime outside one factor may divide the other.

The [checker](../experiments/cycle_actual_primes.py) tests
66,667 odd states, 7,407 possible peak neighborhoods, 25,071
short cyclic words and 98,255 prime and count combinations
with negative character. In 572 of the last tests the prime
actually divides $D$. For instance $N=10,s=6$ give $c=6$,
$D=295=5\cdot59$, $\chi_6(59)=-1$ and $59\mid F_1$.
This is only an arithmetic example of the even-count exception.
None of these tests constructs or excludes a nontrivial cycle.
