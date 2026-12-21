# Exact wire cost for sums of delays

21 December 2026 · [Binary carries](Carry-window-tensors.md) · [Cycles](Adelic-cycles.md) · [Comparison theorems](Recorded-windows.md) · [A period-120 example](Primitive-frequency.md) · [At a switch](Walsh-switches.md#3-an-exact-cost-at-two-different-primes) · [Powers of two](Dyadic-cycles.md) · [Squaring the denominator](Squared-denominators.md)

Here the three sites see **time sums** rather than two copies of a
label. This changes the answer on a cycle. In particular we can
turn a short recurrence into a cheap model even when many shifted
columns are distinct. The model need only be integral at its
output and may differ on every entry by a multiple of the modulus.

Three consequences are proved below.

* For an arbitrary periodic integer vector sequence the minimum
  modular wire cost equals $3/2$ times the logarithm of the longest
  of its shortest prime-power recurrences, using 1 in place of 0.
  This works also at primes dividing the period.
* The [six rational examples](Primitive-frequency.md) of period 120
  cost $\tfrac32\log_2 30$ modulo their common denominator $q$.
  The cost goes back to $\tfrac32\log_2 88$ modulo $q^2$.
  Both bounds hold for unrestricted integral models. The same method
  gives orders $32$ and $88$ on [twelve more cycles](Split-pairs.md).
* For a positive integer trajectory the same cost formula holds on
  a triangle of observed delays at a specified finite cutoff. Any
  strict saving at that scale forces the state at the given delay
  to belong to a cycle. Deriving a saving for every fixed start
  remains open. A [separate estimate](Approximate-sums.md) allows
  a small real error in addition to the congruence.

The proofs on this page are paper arguments. The local gate equations,
the field case of recurrence propagation and the recorded-label slice
test are [checked in Lean](FORMALIZATION.md). So are the
[sum-of-delays slice lower bound over a field](../lean/ColoredCarry/DelaySums.lean)
and its implication for cycle entry. The prime-power lifting
argument and the optimization for these different arrays are not
part of that audit.

## 1. Model and lower bound

Use the [unit triangle model](Recorded-windows.md#1-cost-and-hypotheses)
with $w=3/2$. Charge each product of pairwise wires of dimensions
$a,b,c$ by $C=\log_2(abc)$, allowing arbitrary local maps over
$\overline{\mathbb Q}$. For a sum charge
$\mathcal C=w\log_2\sum_i 2^{C_i/w}$. The zero convention is zero
bits. Every such model has slice rank at most $2^{\mathcal C/w}$.
Indeed slice each product at its smallest site, using at most
$\min(ab,bc,ca)\le(abc)^{2/3}$ slices. This elementary estimate
will allow even the defining local maps to have denominators.

For an integer matrix $A$ of $R$ columns define

$$
 r_{p,h}(A)=\#\{i:v_p(s_i)<h\},\qquad
 r_M(A)=\max_{p^h\parallel M} r_{p,h}(A),\quad M>1,           \tag{1}
$$

where the $s_i$ are its nonzero Smith factors. Over $\mathbb Z/p^h$
this is the least number of generators of the column image, by
Smith form. The number for a submodule cannot increase. For
example, the dimension of the elements killed by $p$ counts exactly
one per nonzero cyclic summand and is monotone under inclusion.

Fix an integer tensor $Z$ such that

$$
             Z_{:,j,l}\equiv A_{:,j+l}\pmod M
       \qquad (j,l\ge0,\ j+l<R).                             \tag{2}
$$

Each delay site has $R$ labels, numbered from zero. Impose **no**
condition above the cutoff, even on entries with the same sum.
Then

$$
             \mathcal C(Z)\ \ge\
             w\log_2\max(1,r_M(A)).                          \tag{3}
$$

**Proof.** Fix $p^h\parallel M$ attaining $r=r_M(A)>0$. Suppose a
slice representation has $a$ slices separated at site $l$ and $b$
separated at the other two sites combined. We show $a+b\ge r$.
If $a\ge r$ we are done. Otherwise choose a nonzero functional
$u=(u_0,\dots,u_a,0,\dots,0)$ annihilating the $a$ separate vectors
at site $l$. The contracted matrix has rank at most $b$. Work in
a number field containing all coefficients and localize at any
place over $p$. Rescale $u$ to integral entries with at least one
unit. This rescaling does not change the rank.

Keep columns $0\le j<R-a$. Over the local integers their contracted
matrix is congruent modulo $p^h$ to $A B_u$, where $B_u$ is the
$R$ by $R-a$ matrix of multiplication by $\sum_{l=0}^a u_l X^l$
on polynomials of degree $<R-a$. This is ordinary polynomial
multiplication. No unknown entry of (2) is used. Modulo the maximal
ideal, $B_u$ is injective, since the polynomial is nonzero.

Write the integer Smith form $P A Q=\operatorname{diag}(s_i)$,
with the appropriate rectangular zeros. Reduce the first $r$ rows
of $Q^{-1}B_u$ modulo the maximal ideal. Their rank is at least
$r-a$ since dropping $R-r$ rows loses at most that much. Choose
$r-a$ independent columns there. The corresponding columns of the
**actual contracted matrix** must be independent in characteristic
zero. Otherwise normalize a nontrivial dependence to integral
coefficients with at least one unit. Multiply by $P$ and use the
congruence. For every $i\le r$ the combination in row $i$ of
$Q^{-1}B_u$ is divisible by $p^h/s_i$ in the local ring, hence
vanishes in the residue field. This contradicts the selected
independence. Thus $b\ge r-a$, proving (3).

The characteristic-zero version with equality on the observed entries
uses ordinary rank and the same polynomial multiplication directly.
The proof is independent of any nonsingularity of a Fourier matrix
after reduction.

## 2. Turning a recurrence into an integral model

Suppose the prescribed vector columns $A_{:,j}$ obey, modulo
each exact prime power of $M$, a monic relation of degree at most
$r=r_M(A)$ at every available origin. Multiplying by a power of
$X$ equalizes degrees and coefficientwise Chinese remaindering gives
one monic polynomial of degree $r$ modulo $M$. The same reasoning
works with any given common upper bound $r$ for the degrees.

For $r>0$ lift the polynomial to an integer monic polynomial $F$
with distinct complex roots. This is always possible by changing
only the constant term by multiples of $M$. The derivative is
fixed and has finitely many roots to avoid. One may avoid zero
as well. Lift the first $r$ columns arbitrarily as integers and
continue by the lifted recurrence to obtain $v_j$ for $j\ge0$.
The entries agree with the prescribed ones modulo $M$. The solutions
have the form $v_j=\sum_{i=1}^r c_i\alpha_i^j$ for fixed algebraic
vectors $c_i$ and roots $\alpha_i$ of $F$. Therefore

$$
 Z_{:,j,l}=v_{j+l}
        =\sum_{i=1}^r c_i\,\alpha_i^j\alpha_i^l               \tag{4}
$$

is an integral output of aggregate cost at most $w\log_2 r$.
If the original sequence is given for every future sum and the
recurrences continue to hold there, (4) works on the whole square.
If $r=0$, use zero. If $r=R$ and just the triangle is prescribed,
any degree-$R$ recurrence works. No cost is assigned to the heights
of the local maps in this model.

### The cyclic case

Let $x_i$ be a period-$n$ sequence of integer vectors, $i$ read
modulo $n$. Set $R=n$, $A_{(i,u),j}=x_{i+j,u}$ and

$$
                 T_{(i,u),j,l}=x_{i+j+l,u}.
$$

Then for **every** $M>1$,

$$
 \boxed{\quad\min_{Z\equiv T\bmod M}\mathcal C(Z)
       =w\log_2\max(1,r_M(A)).\quad}                          \tag{5}
$$

Indeed over $\mathbb Z/p^h$ the first $r_{p,h}$ columns generate
the full image. Pass first to the image modulo $p$ **times that
image**, of dimension $r_{p,h}$. A shift of the row origins takes
each column to the next, so the first dependence already spans
all later columns. Lift the spanning assertion back by successively
removing multiples of $p$ up to $p^h$. This gives a monic recurrence
which holds forever by shifting the origins. Use (4) for the upper
bound and (3) for the lower bound. Equivalently, one may continue
the original sequence by the lifted scalar recurrence and take its
entries at the ordinary integer sums $i+j+l$. The lifted output
need not be periodic over the integers.

At primes away from $n$ the [adelic formula](Adelic-cycles.md#1-the-local-and-geometric-values)
for a scalar trace explains this result by diagonalization. At a
prime dividing $n$ the local Fourier inverse can lose precision.
The argument above still gives the exact minimum cost of a congruent
model. This is a statement about that optimization, not a formula
for the finite-scale functional of the unmodified tensor.

## 3. A genuine saving and its disappearance

Take the [period-$8pr$ family](Primitive-frequency.md) with distinct
odd primes $p<r$. Here $p$ denotes a size, not necessarily a prime
of the modulus. Work modulo the actual odd denominator $q>1$ of
the reduced rational cycle. The step on numerators loses its
additive term. Choose integer lifts $b,c$ of $3/4,1/2$ modulo $q$
with $b\ne0$ and put $a=b^2$. At the four phases of block $u$
the following integers agree with the true trace.

$$
 (z_{4u},z_{4u+1},z_{4u+2},z_{4u+3})
      =x_0 a^u(1,\ 1-c\sigma_u,\ b,\ b(1-c\tau_u)),
$$

where $\sigma_u=(-1)^u f(u)$ and $\tau_u=(-1)^u g(u)$ are the
two signs in that construction. The part ignoring both signs
satisfies $(S^2-b)z=0$ for forward shift $S$. The first correction
is annihilated by $S^{4p}+a^p$ and the second by $S^{4r}+a^r$,
since their signs reverse after $p,r$ blocks respectively.
The polynomials share the factor $S^4+a$. Hence the trace has a
monic annihilator of degree

$$
                      2+4p+4r-4=4(p+r)-2 .
$$

Here one can take the product of all three polynomials divided
by the shared factor once. This gives an upper bound on (1), or
a direct model by (4). In comparison the rational order is
$8pr-4(p-1)(r-1)$. As the smaller prime grows this saves an
unbounded number of bits in the three-site cost.

At $p=3,r=5$ all six cycles have
$q=213\,771\,625=5^3\cdot193\cdot8861$. The Smith counts are

| Prime | Through the exact depth in $q$ | At the next depth |
| ---: | --- | ---: |
| 5 | 30, 30, 30 | 88 |
| 193 | 30 | 88 |
| 8861 | 30 | 88 |

The construction attains 30. Formula (5) thus gives an **exact**
change from $\tfrac32\log_2 30$ to $\tfrac32\log_2 88$ as the
modulus goes from $q$ to $q^2$. In fact one extra power at just
one of the three primes suffices, even at 5 which divides the
period. This is a saving on the reduced numerator tensor after
using the actual input. The denominator $q$ cannot be replaced
by the closing denominator $2^n-3^s$ in this proof. An integer
cycle has $q=1$ and gets no such upper bound.

## 4. Sums of delays on a finite carry window

Use the [ordinary binary records](Carry-window-tensors.md#1-the-record-and-its-local-equations)
$d_t$ of the starting state and its incoming carries. Let $s=0$
for the ordinary record $v_t=d_t$, or choose a lag $s>0$ and use
$v_t=d_{t+s}-d_t$. Here $s$ is a lag, independent of the previous
odd-count notation. For $N$ shortened steps and $R=k+1$ define

$$
 A_{(i,u),j}=v_{i+j,u},\qquad
 0\le i\le N-k-s,\quad 0\le j\le k .
$$

The entries in the triangle (2) are just $v_{i+j+l,u}$. Thus a
model is asked for all **splits of observed delays**. Its outputs
beyond the triangle may be anything. No future trajectory or
cyclic wrap is specified.

Write $B(t)=t(t+3)/2$, $H=\max_{p^h\parallel M} h$. Take

$$
             N\ge\max\{B(k+s),\ B(s)+Hk\}.                  \tag{6}
$$

Then the minimum cost in (2) is exactly

$$
                 w\log_2\max(1,r_M(A)).                     \tag{7}
$$

For square-free $M$ or $H\le(k+2s+3)/2$ the usual cutoff $B(k+s)$
already suffices. For a prime power, the number $r_{p,h}$ is the
ordinary field rank at $h=1$, but can exceed it at larger depths.

**Proof.** It suffices to show that if $r=r_{p,h}<R$, the columns
admit a monic recurrence of degree at most $r$ modulo $p^h$ that
continues forever. Fix the local ring $O=\mathbb Z/p^h$. The first
$r+1$ columns have a relation with at least one unit coefficient.
Indeed their image is a submodule of the column image, so it needs
at most $r$ generators. The indicated generating list can be
shortened by choosing a basis modulo $p$ times this submodule and
lifting, as in the cyclic proof.

Write $P(S)v=0$ for this relation at the observed origins and let
$j\le r$ be the degree of $P$ after reduction modulo $p$. In $O[X]$
factor

$$
              P=UQ,\qquad Q\text{ monic of degree }j,\quad
              \deg U\le k-j,\quad U\bmod p\text{ constant nonzero}.
$$

To see this, start modulo $p$ by dividing by the leading coefficient.
If $UQ$ is correct modulo $p^a$ for $1\le a<h$, divide the error
$(P-UQ)/p^a$ modulo $p$ by the current monic $Q\bmod p$.
Add $p^a$ times the quotient to $U$ and $p^a$ times the remainder
divided by $U\bmod p$ to $Q$. This preserves the degree bounds and
works one power deeper. Since $U$ is a unit constant plus a multiple
of $p$, its polynomial inverse is given by a finite geometric sum
of degree at most $(h-1)(k-j)$.

It follows that $Q(S)v$ vanishes at least at origins
$0\le i\le N-k-s-(h-1)(k-j)$. For the ordinary records this gives
a monic relation of order $j+s$, using $Q(X)(X^s-1)$ when $s>0$.
The recurrence fits through time $N-h(k-j)$. This is at least
$B(j+s)$ by (6), since $B(j+s)+h(k-j)$ is convex in $j$ and is
bounded above by its endpoint values on $[0,k]$.

The [binary adder proof](Carry-window-tensors.md#2-from-a-finite-rank-defect-to-a-repeat)
works for monic recurrences over $O$ as follows. All streams and
their shifts are linear forms in the same $j+s$ fundamental solution
sequences obtained from unit initial vectors. Those sequences evolve
by a common matrix. Adjoin their pairwise products, including squares.
All gate residuals then evolve as outputs of a matrix of size
$B(j+s)$. Cayley–Hamilton over the commutative ring propagates
the vanishing. The gates recover the true bits since $1-2C=\pm1$
for an incoming bit $C$ and zero and one are distinct in $O$.
Order zero means the zero streams, with the same conclusion by
direct substitution. Hence the recurrence continues on the actual
records, including all future origins. In particular the first $j$
columns generate the image, so $j=r$.

Use (4) with these recurrences and (3) for the reverse inequality.
When a local rank equals $R$, the triangle alone always admits
the degree-$R$ construction. This proves (7). In the deficient
case every relation modulo that prime power also persists. Indeed
the first $r$ columns minimally generate the finite module.
To justify persistence even for relations with no unit coefficient,
divide their common $p$-power out and use the same factorization
at the smaller depth, then multiply back. This last argument
applies to arbitrary relations of degree at most $k$.

**Interpretation.** When $R>1$, a strict saving below $w\log_2 R$
forces a rank defect modulo any prime of $M$, and hence a
[cycle through $x_k$](../lean/ColoredCarry/ReturnTime.lean).
Conversely a bounded orbit has an eventual period $l$ and preperiod
$t$, so $X^t(X^l-1)$ annihilates the ordinary stream and every
difference. All widths beyond that order have bounded cost.
For $s=2$, once the known cycle is reached the matrix has only
the transient columns. At each cutoff its rank at every depth is
$\min(k+1,t)$ for a start entering that cycle at time $t$, by
the unit anti-diagonal argument. A zero or one-column tensor can
cost zero under our convention.

This criterion complements the [copied-label tensor](Carry-window-tensors.md#3-the-same-array-at-every-prime).
There a nontrivial cycle costs $\log_2 R+O(1)$ as the width grows.
Here arbitrary cycles have bounded cost. The lower bound does
not produce a saving for an unproved positive start.

## 5. Reproduction

The [calculator](../experiments/delay_sums.py) solves the simultaneous
recurrences by unit pivots and division by powers of the relevant
prime. It lifts the common polynomial so that modulo one auxiliary
prime not dividing $Mr$ the polynomial equals $X^r-1$. This
certifies distinct nonzero roots in characteristic zero. Output
coefficients start with the constant term.

For start 3, $k=6$ and lag two, modulo 72, the calculator returns
$X^4+144$. This polynomial vanishes on the recorded delays modulo
72 because the fourth and later delays are zero. It is separable
over the rationals. Four terms cost three bits. For the cyclic
trace $1,2,4,3$, the rank increases from one modulo five to three
modulo 25 even though the period stays four.

```bash
python3 experiments/delay_sums.py --seed 3 --delay 6 --modulus 72
python3 experiments/delay_sums.py --cycle 1 2 4 3 --modulus 25
python3 experiments/check_delay_sums.py > /tmp/sums.json
diff -u experiments/delay_sum_results.json /tmp/sums.json
```

The [checks](../experiments/check_delay_sums.py) include direct
enumeration of monic recurrences on 2,604 short sequences, 384
carry tests and both constructions on all six period-120 examples.
For each recurrence lift on those examples the code checks all
358 possible integer sums of three times, including both wraps.
The [output](../experiments/delay_sum_results.json) records the
layer counts, test sizes and two model certificates.
