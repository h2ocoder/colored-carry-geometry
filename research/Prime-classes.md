# Which prime powers stay up together?

[Two-base proof](Paired-powers.md) · [Almost all prime bases](Base-interval-bound.md) · [Earlier exceptional exponents](Exceptional-power-descent.md)

Take one division by two per step. Thus $T(x)=x/2$ on even inputs
and $T(x)=(3x+1)/2$ on odd ones. Let $\tau(x)$ be the first positive
time when $T^j(x)<x$, or infinity if it never happens.

The four bases $3,7,11,19$ are the first four primes congruent to
3 modulo 4. Pick **one exponent** $m$ for all four. Among the six
pairs, only **7 and 11** can both stay above their starts through
step five. The same pair can do this for arbitrarily long finite
times. In fact, for all sufficiently large $K$,

$$
\#\{2^K\le m<2^{K+1}:\ \tau(7^m)>K,\ \tau(11^m)>K\}
\ \ge\ c\,2^{0.64K}
$$

with some absolute $c>0$. The lower bound is asymptotic.
The two statements have different proofs. The first takes five
parity decisions. The second involves choosing successive bits of
one exponent to control two orbits.

## 1. The five-step test

Even starts drop immediately. An odd $x>1$ with $x\equiv1\pmod4$
drops at step two since $T^2(x)=(3x+1)/4$. This settles base 2,
all odd primes congruent to 1 modulo 4, and every even exponent.

For any odd $x>1$ we have the exact test

$$
\tau(x)>5\quad\Longleftrightarrow\quad
x\bmod32\in\{7,15,27,31\}.
$$

Each parity decision removes one factor of 2 from the difference
of two inputs following that decision. Hence $x\bmod32$ fixes the
first five decisions. For $x\equiv3\pmod4$ the only five-bit
words with positive slope margin at every prefix are 11101, 11110,
11011, 11111, respectively, where 1 denotes an odd input.
Here positive margin means $3^{S_j}>2^j$, with $S_j$ the number of
ones so far. These words force growth at every prefix.
The other four start residues $3,11,19,23\bmod32$ first cross
below slope one at steps $4,5,4,5$. Their least positive
representatives actually drop then. Every larger input in the
class drops then too, because the iterate minus the start is
affine with negative slope on that class.

Applying the test to $x=p^m$ gives the full table. The last column
lists all allowed residues, with no condition on higher bits.

| $p\bmod 32$ | Examples of prime bases | $m\bmod 8$ with $\tau(p^m)>5$ |
|---:|---|---|
| 3 | 3, 67 | 3 |
| 7 | 7, 71 | 1, 5 |
| 11 | 11, 43 | 5 |
| 15 | 47, 79 | 1, 3, 5, 7 |
| 19 | 19, 83 | 7 |
| 23 | 23, 151 | 3, 7 |
| 27 | 59, 251 | 1 |
| 31 | 31, 127 | 1, 3, 5, 7 |

Odd units modulo 32 have eighth power 1 by successive squaring.
So the only overlap among the original four bases is
$m\equiv5\pmod8$ for 7 and 11. For instance,

| $m$ | $\tau(3^m)$ | $\tau(7^m)$ | $\tau(11^m)$ | $\tau(19^m)$ |
|---:|---:|---:|---:|---:|
| 5 | 4 | 10 | 27 | 4 |
| 1,637 | 4 | 23 | 20 | 4 |

The [checker and seed construction](../experiments/paired_powers.py)
also give an [example for $K=256$](../experiments/paired_powers_results.json)
whose two first drops are at 557 and 652.

## 2. One family of exponent sets for every binary ending

For an odd base $p\equiv3\pmod4$ let $d=v_2(p+1)$. This counts the
consecutive ones at the right of its binary expansion. With odd $m$,
the geometric sum gives $v_2(p^m+1)=d$. At an odd step,
$T(x)+1=3(x+1)/2$. Consequently the first $d$ inputs are odd and
the next is even.

| $d$ | Base class | Examples | Forced parity prefix |
|---:|---|---|---|
| 2 | $3\bmod8$ | 3, 11, 19, 43, 59 | 110 |
| 3 | $7\bmod16$ | 7, 23, 71 | 1110 |
| 4 | $15\bmod32$ | 47, 79 | 11110 |
| 5 | $31\bmod64$ | 31, 223 | 111110 |
| 7 | $127\bmod256$ | 127, 383 | 11111110 |

**Exact relabeling.** If $q$ has the same $d$, for every $r\ge1$
there is a unique odd $u_r\bmod2^r$ such that

$$
q\equiv p^{u_r}\pmod{2^{d+r}}.
$$

The multipliers agree at successive precisions,
$u_{r+1}\equiv u_r\pmod{2^r}$. For **every** exponent $m$ the first
$d+r$ decisions for $q^m$ are exactly those for $p^n$ whenever
$n\equiv u_rm\pmod{2^r}$.

To prove this, successive squaring gives
$v_2(p^k-1)=d+v_2(k)$ for positive even $k$, starting with
$v_2(p^2-1)=d+1$. Hence the $2^{r-1}$ odd powers modulo
$2^{d+r}$ with exponents below $2^r$ are distinct. They are
all $2^d-1\bmod 2^{d+1}$, and there are exactly that many
residues in the class. This gives existence and uniqueness and,
by reduction, compatibility. Taking powers and using the
parity correspondence proves the claim.

For instance $11\equiv3^7$ and $19\equiv3^5\pmod{32}$.
The single surviving exponent class $3\bmod8$ for base 3 pulls
back to $5\bmod8$ for 11 and $7\bmod8$ for 19. Every extra bit of
precision gives the next refinement of this same permutation.

**Application to the earlier deadline.** In each block
$2^K\le m<2^{K+1}$ take $r=K$ and choose $n$ in that same block.
For $j\le K$ both powers exceed or equal $3^j$. The formula

$$
2^j T^j(x)=3^{S_j}x+C_j,\qquad 0\le C_j\le3^j-2^j
$$

then makes an actual drop equivalent to a slope below 1.
The bound on $C_j$ follows by induction, keeping $C_j$ at an
even step and replacing it by $3C_j+2^j$ at an odd one.
Thus multiplication by $u_K$ on the low bits permutes the
**entire first-drop distribution up to time $K$**, including the
exponents missing that deadline. This explains the identical
[earlier counts](Exceptional-power-descent.md) for 11 and 19,
and for 7 and 23. The largest first drops beyond the window can
differ.

These compatible multipliers give a single odd 2-adic unit.
For two distinct primes it is irrational. If it were $a/b$ with
positive odd denominator, raising the congruences to $b$ would
force $q^b=p^a$ at every binary precision, hence as rational
numbers. Unique factorization rules this out. Matching every
finite precision therefore makes no identification between two
fixed positive integer exponents for all time.

## 3. What changing the number of trailing ones does

For a fixed observation length $L$, let odd positive exponents
range uniformly through larger and larger complete blocks.
The limiting distribution of the initial decisions is exactly
$d$ ones, one zero, then independent fair bits. Indeed the odd
powers at precision $L>d$ fill all residues with that prefix,
each equally often. The slope test for first drop is exact on
these blocks once $2^K\ge L$.

The probability of staying up through any fixed step is
nondecreasing with $d$. Couple the two words as
$1^d0bW$ and $1^{d+1}0W$, with $b$ a fair bit independent of the
fair tail $W$. The second word has at least as many ones at every
prefix. For $L\ge d+2$ both still have the required marginal laws.

There is also a scale for the delay. Write $a=\log_2 3$ and let
$J_d$ be the first slope crossing in this limiting word. Then

$$
\frac{a(d-1)}{2-a}<\mathbb E J_d
<\frac{a(d-1)+2}{2-a}.
$$

In particular the mean in the **limiting distribution** is
$3.81884\ldots\,d+O(1)$. After the forced prefix the margin is
$h=(a-1)d-1>0$. Each additional bit has mean increment
$-(2-a)/2=-\lambda$. If $N$ is the number of additional bits
until crossing, the margin stopped at $\min(N,n)$ has expectation
$h-\lambda\mathbb E\min(N,n)$ by independence at each step.
It is at least $-1$, so $\mathbb E N$ is finite. Passing to the
limit is justified by the integrable bound $h+N$.
The final margin lies strictly between $-1$ and 0 since $a$ is
irrational. Substituting $J_d=d+1+N$ proves the bounds.
This calculation makes no assertion about averaging unbounded
actual stopping times before taking the distributional limit.

## 4. How much of this works for all primes?

The distinction between bases uses their low binary digits.
Every relabeling above holds for odd composite bases as well.
Along a prime-index chain $p\mapsto P(p)$, where $P(i)$ is the
$i$th prime, each link can be classified by those same digits.
For example $11\mapsto31\mapsto127\mapsto709$ has depths
$2,5,7,1$. The last base drops by step two at every positive
exponent. These results give no extra predictive role to prime
rank once the residues are specified.

**Two bases at once.** The [paired proof](Paired-powers.md)
classifies all pairs of equal depth. At depth 2 or 3 two bases admit
simultaneous arbitrarily long delays exactly when they agree
modulo 32. At depth
4 there is exactly one obstruction, $q\equiv 7p+6\pmod{256}$.
At every depth $d\ge5$ all equal-depth pairs admit arbitrarily
long joint delays. The proof also handles many unequal depths,
including 7 and 11.

**Many exponents at once.** The [interval proof](Base-interval-bound.md)
shows that, for a set of primes of relative density one, every
positive exponent $m\le p^{0.06457166\ldots}$ gives a first drop.
On that same set of bases, even an arbitrarily large exponent
gives a drop if it has at most $\lfloor(\log_2 p)/360\rfloor$
runs of binary ones. These asymptotic results need no computation.
They allow exceptions among the prime bases.

**A finite base range with unbounded exponents.** For every prime
below 10,000 and every positive exponent expressible as the sum
of at most six signed powers of two, the first drop occurs by
step **842**. This covers all exponents with up to three runs of
binary ones since a run from bit $i$ through $j$ is
$2^{j+1}-2^i$. The bound is attained at

$$
p=5279,\qquad m=1-2^9-2^{186}+2^{200}+2^{364}+2^{547}.
$$

**The higher bits may even be dense.** For a prime below 10,000
it suffices to impose the six-term restriction on the integer
$m\bmod 2^{840}$. For example, all exponents whose low 840 bits
have at most three runs of ones are covered, with completely
arbitrary bits above them.

In fact the survey gives six tests, and passing **any one** suffices.

| Signed weight at most | Number of low bits to test | Guaranteed drop by |
|---:|---:|---:|
| 1 | 87 | 89 |
| 2 | 252 | 254 |
| 3 | 434 | 436 |
| 4 | 547 | 549 |
| 5 | 742 | 744 |
| 6 | 840 | 842 |

To see this, write $J$ for the last column and $r=m\bmod2^{J-2}$.
Even $m$ is automatic. For odd $m$, $r$ is positive. At depth
$d\ge2$ the powers $p^r$ and $p^m$ have the same first $J$
decisions because $d+J-2\ge J$. If the smaller start drops at
some step $j\le J$, then $3^{S_j}<2^j$ there and the same affine
formula forces the larger start to drop too. The last column is
obtained by taking the running maximum of the crossing times over
the corresponding signed-prefix levels of the weight-six run.
Every terminal exponent of weight at most that level either
appears as a positive prefix or has been covered by an earlier
crossing. Thus the tests exclude a possible non-dropping exponent
unless it fails all six low-bit conditions.

The [C++ checker](../experiments/sparse_primes.cpp) applies the
[finite recursion proof](Exceptional-power-descent.md#2-eliminating-infinite-families-by-the-bits-of-the-exponent)
to the 619 prime bases in the active class. Every branch either
ends at a checked exponent or has its remaining high digits
covered by a proved bound on the shared prefix. The other 610
primes drop by step two. The [recorded run](../experiments/sparse_primes_results.txt)
processed 5,860,424,055 signed prefixes. Its 1,280-bit precision
limits the lengths of parity words in the program. A failure
to find the required crossing raises an error.

To accelerate shared prefixes, at exponent $r$ store $x=T^i(p^r)$
and $f=3^{S_i}p^r$. A signed bit at position $b$ shares the first
$i=d+b$ decisions. Reuse that state by adding

$$
\Delta=f\,(p^{\pm2^b}-1)/2^i
$$

to $x$ and $2^i\Delta$ to $f$. These are exact modular updates
even at negative partial exponents, using odd inverses. Only
known low bits are used. When too few remain the program replays
at higher precision. For small positive exponents it checks the
actual value too. Each maximizing witness is replayed one
decision at a time.

The [independent Python recursion](../experiments/sparse_prime_survey.py)
reproduces the weight-four survey, including the maxima for
every active base. Its [summary](../experiments/sparse_prime_survey_results.json)
contains a digest of the individual records. The weight-six
comparison includes all four earlier Python certificates and
a direct replay of the 619 maximizing witnesses.

### Reproduction

Use Python 3.9 or later with assertions enabled, GCC with OpenMP,
and GMP on 64-bit Linux. Run from the repository root.

```bash
set -e -o pipefail
python3 experiments/paired_powers.py | cmp - experiments/paired_powers_results.json
python3 experiments/sparse_prime_survey.py | cmp - experiments/sparse_prime_survey_results.json
g++ -O3 -std=c++17 -fopenmp experiments/sparse_primes.cpp -lgmpxx -lgmp -o /tmp/sparse-primes
for w in 4 6; do
    OMP_NUM_THREADS=7 /tmp/sparse-primes 10000 "$w" 1 > "/tmp/prime-survey-$w.txt"
    python3 experiments/check_sparse_primes.py "/tmp/prime-survey-$w.txt"
done
tail -n 6 /tmp/prime-survey-6.txt | cmp - experiments/sparse_primes_results.txt
```

A first drop reaches a smaller integer. It does not by itself
prove convergence to 1. Neither an exponent missing a deadline
nor a sequence of longer and longer delays proves that any
individual positive integer fails to drop forever.
