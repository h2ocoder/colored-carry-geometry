# Arbitrarily many prime starts with one first landing

16 December 2026 · [Geometry checker](../experiments/drop_prime_common_landing.py)
· [Four first-prime records](Drop-first-appearances.md)
· [The prime graph](Drop-stride-chains.md)

The four record primes at lengths 114, 109, 104 and 99 suggest a
different question. How many primes **on one forward trajectory**
can have the same first landing? There is no finite bound, even
if we impose the following arithmetic constraints.

## 1. Statement

Write $P(j)$ for the $j$th prime and $T$ for the shortened Collatz
map. Let $M$ be the product of any nonempty finite set of distinct
primes above three. It can include an entire prime-index chain.
Let $g$ be the gcd of the coordinates of the lattice
$$
              2^k=3^s\bmod M,\qquad (s,k)\in\mathbb Z^2
$$
as in [the graph theorem](Drop-stride-chains.md). For any $r$
and any unit $a\bmod M$, there are infinitely many finite
trajectory segments containing at least $r$ different primes
$X_1<\cdots<X_r$ in that order, followed by a common value $Y$.
For every selected prime the following hold simultaneously.

* Its **first strict drop** is to $Y$. The drop lengths are distinct.
* $X_i\equiv Y\equiv a\bmod M$, so $M$ divides every drop distance.
* For its shortened length $k_i$ and number of ones $s_i$,
  $M\mid 2^{k_i}-3^{s_i}$ and $\gcd(s_i,k_i)=g$.

In particular the primes dividing $M$ form a clique in the
compatibility graph **if and only if** we can have such groups
of arbitrary size with all count pairs primitive. For
$23,83,431$ the answer is yes. Including 3001 forces a common
factor two, which is achievable as the exact gcd throughout.

We can also put the prime values' phases
$\{\eta X_i\}$, $\eta=6-1/\log_2(9/8)$, in any one prescribed
open arc, with $\{\eta Y\}$ in a separately prescribed open arc.
For any fixed $B$ and $\epsilon>0$, their indices
$P^{-1}(X_i)$ can simultaneously be equal modulo $B$ and have
phases in one interval of length at most $\epsilon$. The latter
residue and interval are **shared**, with their location unspecified.
We can even prescribe the same exact valuation $e_p\ge1$ of
every gap $X_i-Y$ at each $p\mid M$, with $e_p$ chosen separately
for each prime.

The construction uses at most **three** halvings between odd
values, through the odd value $Y/2$. At $Y$ all odd starts on the
segment dropping there have odd distances, and exactly one of
those distances is divisible by three. Another landing fails
avoidance, as shown below. A [second construction](Drop-prime-tree.md)
achieves avoidance at **every** landing with cap four and retains
the optimum count gcd. These are prime starts on
open paths. They need not be first primes of their lengths and
there is no cycle conclusion.

## 2. Construct many eligible points on the same path

Put $\alpha=\log_2 3$. Choose any sufficiently large fixed
number $m\ge4$ of prospective points. First choose $t,u$ with
$$
 \delta=u-t\alpha\in(0.30,0.38),\qquad 2^u=3^t\bmod M,\qquad
 \gcd(t,u)=g .
$$
There are infinitely many choices by the
[lattice density proof](Drop-stride-chains.md). Restricting the
error to this interval multiplies each finite congruence density by 0.08,
and the same large-gcd tail estimate applies.

Use the following template for both the terminal word $H$ with
$(t,u)$ ones and bits and an expanding word $W$ with counts
$(s,k)$. For generic counts $(T_0,K_0)$ use
$$
  1\ (110\text{ or }101)^b\ 1^c\ (10)^d\ (100)^e,\qquad
  d=K_0-T_0-b-2e,\quad c=T_0-1-2b-d-e .
$$
Here $e=0$ for $H$ and $e=1$ for $W$. For fixed $b$ take counts
large enough that $c,d\ge3$ since $K_0/T_0\to\alpha\in(1,2)$.
For $H$ use $b=M-1$ and choose offset zero modulo $M$. Each
switch adds a unit modulo $M$ to the offset, so we have full
coverage by [the switch argument](Drop-prime-indices.md).
Thus $H$ acts as the identity modulo $M$.

For $W$ put $M_*=\operatorname{lcm}(M,\prod_{5\le\ell\le m}\ell)$
over primes $\ell$. Use $b=M_*-1$ and choose offset zero
modulo $M_*$ by the same argument.
Take $L$ a multiple of $\varphi(M)$, of
$g$ times every prime at most $m$, and of $\ell-1$ for every
prime $5\le\ell\le m$. Choose arbitrarily large $s,k$ with
$$
 \begin{gathered}
       s\equiv k\equiv0\pmod L,\qquad
       0<\sigma=s\alpha-k<\delta/m,\\
       \gcd(t+js,u+jk)=g\qquad(0\le j<m).                      \tag{1}
 \end{gathered}
$$
To justify this choice, the first line alone has positive density
in $s$ by irrational rotation with $k=\lfloor s\alpha\rfloor$.
For any prime $\ell\mid L/g$ the vectors divided by $g$ are
automatically nonzero modulo $\ell$. At every other prime,
$\ell>m$ and at most $m-1$ of the $\ell^2$ residue pairs of
$(s/L,k/L)$ are forbidden by the second line, since $1\le j<m$
is invertible there. For any finite list these conditions are
independent in limiting density by rotation and CRT. The product
of the allowed proportions is positive since $m$ is fixed.
For the tail use
$$
 u+jk=\lceil(t+js)\alpha\rceil\qquad(0\le j<m)
$$
by the first line. For $j\ge1$ the map $s\mapsto t+js$ is
injective. The [large-gcd bound](Drop-stride-chains.md) for
these ceiling pairs gives an upper density $O_m(1/Z)$ of
$s$ with any common prime factor above $Z$ in a divided vector.
This proves (1).

Now $W$ has affine map
$$
         F(x)=(3^s x+C_W)/2^k.
$$
It acts as the identity modulo $M$ and modulo every prime
$5\le\ell\le m$. For both words the prefix through the initial
switches and run of ones has slope at least $9/8$ at every
nonempty step. This includes the dip inside 101 after the
opening one. During the pairs 10, the troughs decrease by
factors $3/4$. For $W$, the last trough before 100 has slope
$(8/3)2^\sigma$, and the final slope $2^\sigma<9/8$ is
strictly above one and below all nonempty proper prefixes.
For $H$ the last odd input has slope $(4/3)2^{-\delta}$,
strictly between 1 and $9/8$ and below all earlier nonempty
prefixes. Its next step increases and the final one drops.

Take the full word $W^{m-1}H$. Starting
at successive block boundaries, the suffix with $j$ remaining
copies of $W$ has final slope $2^{j\sigma-\delta}<1$ and
all proper nonempty prefix slopes above one. Thus **every**
sufficiently large lift of this parity word gives $m$ increasing
odd starts with the same first landing. They have the count
pairs in (1). This step uses only finitely many fixed words
and positive affine offsets.

## 3. Produce primes simultaneously

Put $K=(m-1)k+u$. Fix the initial value $x$ to the required
parity class modulo $2^K$, to $a\bmod M$ and to $2\bmod3$.
Require $Y\equiv2\bmod4$. This fixes two further bits since
increasing $x$ by $2^K$ changes $Y$ by an odd integer. Thus
$x=x_0+12M2^K n$ for $n\ge1$ with $x_0>0$ fixed. The starts
are $F^i(x)=A_i n+B_i$, $0\le i<m$, with
$$
                    A_i=12M2^{K-ik}3^{is}.
$$
All $B_i$ are positive integers. The slopes are distinct, and
the intercept-to-slope ratios are distinct since the translation
in $F$ is positive. These forms are admissible.

* All are odd. The first is $2\bmod3$ by construction and
  all later ones are $2\bmod3$ by the final 100 of $W$.
* At primes dividing $M$ the starts all reduce to the unit $a$.
  At any other $5\le\ell\le m$ they reduce to $x$, so only one
  class of $n$ is forbidden.
* Any remaining prime is larger than $m$ and divides no $A_i$.
  The $m$ forms cannot cover its residue classes.

Apply [Maynard, *Dense clusters of primes in subsets*, Theorem 3.1](https://arxiv.org/pdf/1405.2593#page=2)
to these fixed forms and the full primes. For unrestricted $n$
the distribution conditions follow immediately from counting
integers and Bombieri–Vinogradov at moduli $A_i q$, as detailed
below. The normalized density can be taken as $1/2$. The theorem
then gives at least $c_1\log m$ prime values at once for infinitely
many $n$, with $c_1>0$ independent of $m$. Choose $m$ large
enough before taking $n$ to infinity. Only the ordinary cluster
conclusion is used. The primes need not be consecutive.

**Checks at the landing.** All $m$ starts and just one more odd
input drop first to $Y$. Indeed every internal odd input of
$W$ exceeds that copy's endpoint, and every earlier internal
odd input of $H$ exceeds its last odd input. This follows from
the strict slope comparisons in §2 for large lifts. That last
odd input is $1\bmod3$ by the preceding 10, and $Y$ itself is
$1\bmod3$ by the last 10. This gives exactly one multiple of
three and no even distance at $Y$. The next step halves $Y$
to an odd input. No two successive odd inputs are separated by more than
three halvings.

There is a specific failure elsewhere. At the transition from
the run of ones to at least three 10 pairs in $H$, take $p$ the
last odd of the run, $z=T(p)$, $w=(3z+1)/4$, $v=(3w+1)/4$.
Then $w>p>v$ for large $p$, by slopes $9/8$ and $27/32$
relative to $p$. Both $w$ and $p$ drop first to the odd value
$v$. Thus this construction alone does not give avoidance
throughout the segment.

## 4. Phase and prime-index refinements

Let $I$ be the prescribed open arc. To see that all the phases
can fit, take $k$ in (1) so large that $2^{-k}<|I|$.
The offsets of the phases as $v=\{\eta n\}$ varies are
$A_i v+\eta B_i\bmod1$. First let $z=12M2^u v\bmod1$,
which ranges over the circle. The remaining coefficients are
$$
                     2^{(m-1-i)k}3^{is}.
$$
Choose $z$ to place the first phase inside $I$. At stage
$i\ge1$, changing $z$ by multiples of $2^{-(m-i)k}$
preserves all earlier phases and moves the current one through
a full grid of spacing $2^{-k}$ since $3^{is}$ is odd. Place
it in $I$ and continue. The landing coefficient of $n$ is
$12M3^{(m-1)s+t}$. Changing $v$ by multiples of $1/(12M2^u)$
preserves every start phase while moving the landing phase
through a grid of spacing $2^{-u}$. Choose $u$ large enough at
the outset for this to fit the prescribed landing arc. Since
all arc conditions are open there is a nonempty open arc $J$
of $v$ on which they all hold.

For precision, here is how to apply Maynard on
$\mathcal A=\{n\ge1:\{\eta n\}\in J\}$. Use coefficient
exponent 1, distribution exponent $1/500$, sieve integer 1.
The [verification of Hypothesis 1](Drop-prime-boxes.md) applies
form by form. The integer estimates there use frequency $\eta$.
For the form $p=A_i n+B_i$ the prime estimates instead use
$\eta/A_i$ and translate by $-\eta B_i/A_i$. This fixed rational
multiple satisfies the same exponent-11 lower bound for distance
to the nearest integer, with a constant allowed to depend on $A_i$.
The progression for $n\equiv c\bmod q$ becomes
$p\equiv A_i c+B_i\bmod A_i q$. Admissibility ensures
$\gcd(A_i,B_i)=1$. The exponential sum estimate there is uniform
for these progressions up to $q\le X^{1/500}$ on $X\le n<2X$,
and the ordinary prime counts use Bombieri–Vinogradov at $A_i q$.
The normalization is $\varphi(A_i)/\varphi(A_i q)$ and the
prime count per form is asymptotic to
$|J| A_i X/(\varphi(A_i)\log X)$. All implied constants may
depend on the fixed forms and $J$. The theorem's constant in
the number of primes depends only on the two fixed exponents,
so the preceding choice of $m$ works here as well.

Finally color the resulting prime values by their **prime index**
modulo $B$ and the interval of a fixed partition of the index
phase into arcs of size at most $\epsilon$. Choose $m$ large
enough that at least $r$ primes must share a color. This proves
the claimed simultaneous refinement. It does not require
equidistribution of primes with a prime index.

## 5. Exact gap valuations and finite examples

To obtain the optional valuation refinement, keep **the original
lattice for the counts**. Put $Q=\prod_{p\mid M}p^{e_p+1}$ and
$G=\prod_{p\mid M}p^{e_p}$. Lift $a$ to a unit modulo $Q$.
In the construction of $H$ use $Q-1$ switches and set the offset to
$2^u(a-G)-3^t a\bmod Q$. Use $Q$ in place of $M$ for the
identity map of $W$ (also include all the small primes as before),
the CRT condition on the initial start and
the common factor of the linear coefficients. This only enlarges
the fixed multiple $L$ and preserves the local prime checks and
phase grids. Every prospective start is then $a\bmod Q$, and
$Y\equiv a-G\bmod Q$. This forces the exact valuations without
changing the gcd $g$.

The following checks have different scopes.

* On the orbit of 71707 the primes 71707, 80671, 82891 and
  93253 all first drop to 69940. Their count pairs are primitive.
* The primes 9347903 and 10659871 on the same path first drop to
  8537527. Both gaps and both strides are divisible by 7, with
  primitive counts $(s,k)=(22,35),(8,13)$.
* For $M=1909$ take $(t,u)=(5981,9480)$ and
  $(s,k)=(601825224,953870412)$. The checker builds a terminal
  word with zero offset modulo 1909 and verifies an integer lift.
  It certifies the four suffix count pairs for $0\le j<4$ by
  modular powering and rational logarithm bounds. Here checking
  the orders directly suffices in place of using $\varphi(M)$.
  This last check certifies the geometry, without claiming
  simultaneous prime values for those four forms.

Run `python3 experiments/drop_prime_common_landing.py` to
check the modular construction for 23 and 83 and a small direct
example. The infinitude assertion uses the analytic theorem.
