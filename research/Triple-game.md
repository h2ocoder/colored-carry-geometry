# Steering three parity sequences with one binary choice

[Finite game checker](../experiments/triple_game.cpp) · [Recorded output](../experiments/triple_game_results.txt) · [Two-sequence argument](Paired-powers.md)

Use $T(x)=x/2$ for even inputs and $T(x)=(3x+1)/2$ for odd inputs.
After $j$ decisions with $s$ odd inputs the logarithm of the
multiplicative coefficient is the **margin** $s\alpha-j$,
where $\alpha=\log_2 3$. Positive margins at every nonempty
prefix ensure that a positive integer stays above its start.
Indeed $2^jT^j(x)=3^sx+C_j$ with $C_j\ge0$.

**Computer-assisted theorem.** Fix the low $r\ge4$ bits of an
exponent $m$. Consider three starts
$N_j(m)=U_jG_j^m$, $j=1,2,3$, with each $U_j$ a positive odd
integer and $G_j>1$ odd. The three exponents are identical. Set

$$
d_j=v_2(G_j^2-1)-1,\qquad i_j=r+d_j.
$$

Suppose the three fixed prefixes, each through its own step
$i_j$, have positive margins throughout and **final margins
greater than 5**. Then the bits of $m$ can be extended one at a
time in a way that preserves positive margins on all three paths.
Each path has at least

$$
\boxed{(7n-32)/11}
$$

odd inputs in the next $n$ decisions for every $n\ge0$ along this
extension. In particular, each of the three margins eventually
exceeds any fixed bound.

The same conclusion holds for the low $r\ge6$ bits of an odd
variable $x$ and three starts $U_jx^{k_j}$ with $k_j$ odd, using
$i_j=r$. This includes the three residue functions $x,x^{-1},x^3$.
All operations on odd denominators in this note are modular, using
the inverse modulo the required power of two. A statement about
the parities of $x^{-1}$ refers to integer representatives of
these residues at each finite precision.

## 1. From a family of starts to a move

At a node of precision $r$ use a representative $w$ of the
fixed low bits. The free higher bits form a variable $t$ so
the parameter is $w+2^rt$. At the aligned times let the
three current states be $X(t),Y(t),Z(t)$.

The proof needs the following property at the node and all its
descendants. One more parameter bit advances each aligned time
by one. The parities up to those times are fixed, and

$$
X(t)\equiv X(0)+u t,\qquad
Y(t)\equiv Y(0)+v t,\qquad
Z(t)\equiv Z(0)+w' t\pmod{64}
$$

with odd $u,v,w'$. Each congruence concerns only the indicated
precision. It need not be an affine identity at all precisions.

**Exponent families.** For one path write $i=r+d$.
Successive squaring gives $v_2(G^{2^r}-1)=i$ for $r\ge1$.
Here $d\ge2$, so $i\ge6$. Write $G^{2^r}=1+2^iD$ with $D$
odd. Then modulo $2^{i+6}$,

$$
N(w+2^rt)\equiv N(w)+2^iN(w)D t.
$$

Changing a start by a multiple of $2^i$ preserves its first $i$
decisions. Subtract the two affine iteration formulas along this
prefix and divide by $2^i$. The required coefficient modulo 64
is $3^sN(w)D$, which is odd.

**Power functions of the variable.** When $r\ge6$ the binomial
expansion gives
$U(w+2^rt)^k\equiv Uw^k+2^rUkw^{k-1}t\pmod{2^{r+6}}$.
This holds for negative exponents too by inverting units.
The same subtraction works since $Ukw^{k-1}$ is odd.

**The finite state.** Set $A=v/u$, $B=w'/u$ modulo 32 and
$b=Y(0)-AX(0)$, $c=Z(0)-BX(0)$ modulo 32. Thus throughout the
node

$$
Y\equiv AX+b,\qquad Z\equiv BX+c\pmod{32}.
$$

Record $A,B$ modulo 32, and only $b,c$ modulo 16. There are
$16^4=65{,}536$ states. Allow an adversary to reveal **any**
lift of $b,c$ modulo 32. This gives four possible pairs of
offsets. The actual pair is determined before the next bit is
chosen. A policy handling all four therefore handles the
arithmetic paths.

The controller now chooses $p=X\bmod2$ by selecting $t\bmod2$,
which is possible because $u$ is odd. Then $q=Y\bmod2$ and
$z=Z\bmod2$ satisfy $q=(p+b)\bmod2$, $z=(p+c)\bmod2$.
The next coefficient and offset for the second side are

$$
 A'=3^{q-p}A\pmod{32},\qquad
 b'=\frac{3^q b+q-A'p}{2}\pmod{16}.
$$

Use $B,c,z$ in place of $A,b,q$ for the third side. To see
the coefficient update, choose $\epsilon=t\bmod2$ and substitute
$t=\epsilon+2t'$ into the three congruences modulo 64. After
one step the coefficients of $t'$ modulo 32 are $3^p u,3^q v,
3^z w'$ respectively. Their ratios give the asserted updates.
For the offset subtract $A'T(X)$ from $T(Y)$ modulo 16.
The $X$ term disappears because $3^qA-3^pA'$ vanishes modulo 32.
This verifies the transition, including the loss of one bit in
the division. The next actual lift may again be arbitrary.

## 2. Keeping three credits nonnegative

Give each of the three sides an integer credit between 0 and 63.
For its own next bit a side gains 4 if odd and loses 7 if even,
with excess above 63 discarded. A negative value is forbidden.

The finite check certifies the existence of a nonempty set of
admissible triples of credits in **every** state with the properties

* Both $(32,32,32)$ and $(63,63,63)$ belong to the set.
* For each admitted triple and each of the four offset lifts,
  one of the two bit choices takes it to an admitted triple in
  the next state.

These are local conditions. Induction allows extensions of any
length, regardless of how future lifts are revealed. Start each
credit at 32, retaining the upper cap of 63. If $s$ odd
inputs were taken on a side in the next $n$ decisions, its final
credit is at most $32+4s-7(n-s)$. Nonnegativity gives the stated
bound. Thus its change in margin is at least

$$
n(7\alpha/11-1)-32\alpha/11.
$$

The first coefficient is strictly positive since $3^7>2^{11}$,
and $32\alpha/11<5$ since $3^{32}<2^{55}$. The starting
hypotheses therefore suffice at every prefix.

### Reproducing the certificate

The [C++ checker](../experiments/triple_game.cpp) works with
integer tables. For each state and pair of first and second
credits $x,y$, store the minimum allowed third credit. A value
greater than 63 marks an impossible pair. Begin by allowing all
triples. For each lift and bit choice move the first two credits
forward and look up the third-credit threshold $t$ there. A
negative first or second credit, or an impossible lookup, gives
an impossible choice. Otherwise the required old third credit
is $\max(0,t-g)$, where $g$ is that side's gain of 4 or loss of
7. A requirement above 63 is impossible. Minimize over choices,
then maximize over lifts.

The iteration stabilized at round 720. A separate check directly
verifies both local conditions above for the final tables. For every allowed pair $x,y$ it checks the
smallest admitted third credit, which suffices for every
larger one by monotonicity of the third-credit move. This
verification uses explicit capped moves on all three coordinates.

All 65,536 states passed with no closure failures and common
starting credits of 32. A second compilation and run reproduced
the same output. From the repository root use a 64-bit machine
with at least 1 GB of available memory and GCC with OpenMP.

```bash
set -e -o pipefail
g++ -O3 -std=c++17 -fopenmp -march=native experiments/triple_game.cpp -o /tmp/triple-game
OMP_NUM_THREADS=5 /tmp/triple-game | cmp - experiments/triple_game_results.txt
```

## 3. Counting actual positive integers

Take $K$ large and continue the fixed seed by

$$
n=\left\lceil\frac{11K}{7\alpha}\right\rceil+10
$$

bits along the certified strategy. For sufficiently large $K$
we have $r+n<K$ and every $i_j+n<K$. Each side has already
seen more than $K/\alpha$ ones, so every subsequent margin
through $K$ is positive regardless of how the remaining bits
are chosen. This leaves $2^{K-r-n}$ positive exponents in
$[2^K,2^{K+1})$. It gives a lower bound of

$$
c\,2^{\eta K},\qquad
\eta=1-\frac{11}{7\log_2 3}=0.00853895\ldots
$$

for the number of simultaneous delays through $K$, with $c>0$
depending on the fixed seed. The same count applies to the free
variable $x$ for power functions. Each conclusion uses a finite
prefix and a finite completion. The limiting bit choices need
not be the digits of any positive integer.


## 4. Two families with automatic seeds

* If $G_1,G_2,G_3\equiv-1\pmod{2^{16}}$, take $U_j=1$.
  Start with any odd residue class of $m$ modulo 16. Each odd
  power has at least $d_j\ge16$ initial odd inputs because
  $v_2(G_j^m+1)=d_j$ and $T(y)+1=3(y+1)/2$ on odd inputs.
  At step $d_j+4$ the margin is at least
  $(\alpha-1)d_j-4>5$, and every earlier margin is positive.
  Hence each of the eight odd classes admits the conclusion.

* For three odd multipliers $U,V,W$ agreeing modulo 512, fix
  $x\equiv-U^{-1}\pmod{512}$. Then $Ux,Vx,Wx$ all have nine
  initial odd inputs, giving margin $9(\alpha-1)>5$. This also
  gives examples along the [product grid](Product-differences.md).
  In a fixed row with $a$ odd, take three starts
  $3^a5^{b+k_j}$ with all $k_j$ nonnegative multiples of 128.
  Since $5^{128}\equiv1\pmod{512}$ and 5 generates the units
  congruent to 1 modulo 4 at this precision, one class of $b$
  modulo 128 makes all three starts $-1\bmod512$. Apply the
  exponent version with $r=7$, common base 5 and $i_j=9$.
  These triples permit arbitrarily long joint delays even though
  the offsets $0,1,3$ in the same row always force a drop by
  step eight.

## 5. The adjacent exponent rectangle is completely classified

Fix odd $a\ge1$ and let $x=3^a5^b$. Consider the four corners
$x,5x,9x,45x$ in the [product grid](Product-differences.md).
The triple $x,5x,9x$ forces one drop by step five. **Each other
triple admits arbitrarily long joint delays.** On a single row
$x,5x,25x$ also admits such delays, while $x,5x,125x$ forces one
drop by step eight. These are consequences of the same game
with small explicit seeds.

| Multipliers of $x$ | Precision $j$ | $x\bmod 2^j$ | Odd counts through $j$ |
|---|---:|---:|---|
| 1, 5, 25 | 17 | 31999 | 14, 14, 14 |
| 1, 5, 45 | 31 | 904089851 | 24, 23, 23 |
| 1, 9, 45 | 17 | 93543 | 14, 15, 14 |
| 5, 9, 45 | 33 | 5152799715 | 24, 24, 24 |

Each seed is $3\bmod4$. Since powers of 5 give every residue
$1\bmod4$, there is a class of $b\bmod2^{j-2}$ giving the
indicated $x$. To verify the table start at each displayed
representative times its multiplier. Count the odd inputs $s$
through each step $i$ up to $j$. In all cases $3^s>2^i$ and
at the end $3^s>2^{j+5}$. Apply the exponent theorem with
$r=j-2$, all $G_i=5$ and the three indicated multipliers times
$3^a$ as the $U_i$. Section 3 gives the lower count for $b$ in
every sufficiently large dyadic block.

The four seed rows are also checked in [the Python checker](../experiments/four_primes.py).
