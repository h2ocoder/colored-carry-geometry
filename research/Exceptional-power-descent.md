# Exceptional exponents and the first drop

[Counting proof](Power-descent-fourier.md) · [Previous deadline](Power-orbit-frequencies.md) · [Prime exponents and binary decisions](Prime-power-bits.md)

Use the map $T(x)=x/2$ at even inputs and $T(x)=(3x+1)/2$ at odd
inputs. One step makes one division by 2. Write $\tau(x)$ for the
first positive time at which the value is below $x$, with $\tau=\infty$
if there is no such time.

The previous estimate allowed exceptional exponents $m$ with
$\tau(p^m)>\lfloor\log_2 m\rfloor$. Call these **late**. We
have to distinguish being late from never dropping.

* For each fixed prime $p\equiv3\pmod4$ there are infinitely many
  late exponents. The precise order of their count through $X$ is
  $X^{0.949955527\ldots}/(\log X)^{3/2}$ up to constant factors.
* The proportion of those late exponents still waiting after a
  longer deadline tends to zero. In any interval of $X$ consecutive
  positive exponents, at most
  $O_p(X^{0.935428339\ldots}/(\log X)^{1.435428339\ldots})$
  can fail to drop **ever**. The same upper bound holds for a
  fixed positive odd cofactor $A$ multiplying $p^m$, uniformly in $A$.
  See [the Fourier estimate](Power-descent-fourier.md) for the exact
  constants in the exponents and the finite deadline it bounds.
* For the four bases $3,7,11,19$ we exclude failure to drop
  entirely when $m$ is a sum of at most six signed powers of two.
  The positions of the bits are unbounded. This includes integers
  with up to three runs of ones in binary, of any length.
* For base 3 we also exclude every exponent through $2^{40}$.
  The largest first-drop time there is **673**, attained only at
  $m=363213955315$. This exponent's old deadline was 38.

These results concern descent below the original starting value.
The smaller value need not itself be a power of the original base.
They do not establish convergence to 1 or eliminate all late exponents
from consideration as possible counterexamples.

## 1. What makes an exponent difficult?

The base 2 drops in one step. Every odd start above 1 that is
1 modulo 4 drops in two steps. This handles every prime
$p\equiv1\pmod4$ and every even positive exponent of an odd base.

For the remaining case put $d=v_2(p+1)\ge2$. Throughout, a 1
stands for an odd input and a 0 for an even input. Starts share
their first $j$ parity decisions if and only if they are congruent
modulo $2^j$, since each shared decision removes exactly one factor
of two from their difference. For any nonzero even integer $u$,

$$
 v_2(p^u-1)=d+v_2(u).
$$

This follows by factoring out the odd part of the exponent and
successively squaring, starting with $v_2(p^2-1)=d+1$.
For negative exponents the odd denominator is invertible modulo
every power of 2.

If $m$ is odd the forced initial word is $d$ ones followed by one
zero. Indeed $v_2(p^m+1)=d$, and $T(x)+1=3(x+1)/2$ on odd inputs.
In each block $2^K\le m<2^{K+1}$, $K\ge1$, the odd exponents
therefore give **every** word of length $K+d$ with this prefix
exactly once. Distinct odd exponents in the block differ by less
than $2^K$, so the valuation above makes the words distinct.
Both sets have size $2^{K-1}$.

Write $S_j$ for the number of ones among the first $j$ inputs.
Then

$$
 2^j T^j(x)=3^{S_j}x+C_j,\qquad 0\le C_j\le 3^j-2^j.
$$

On a one replace $C_j$ by $3 C_j+2^j$, and on a zero keep it
unchanged. For $x=p^m$ and $j\le m$, the first drop occurs at the
first crossing $3^{S_j}<2^j$, if any. This uses $C_j<3^j\le p^m$.
For small $m$ the checks below compare actual values as needed.

### Why replacing the old deadline by a constant offset cannot work

Select the word consisting of $d$ ones, a zero and then $K-1$
ones. Its first $K+d$ prefixes all have $3^{S_j}>2^j$. After this,
even if every subsequent operation were a halving, it could not
drop through time

$$
 \left\lfloor (K+d-1)\log_2 3\right\rfloor .
$$

Indeed there are already $K+d-1$ odd inputs. Thus every sufficiently
large dyadic block contains an exponent surviving even the deadline
$\lfloor(\log_2 3)\log_2 m\rfloor$. This is a lower bound on
how long the path stays up. There is no claim of non-descent forever.

There are also many **proved late drops** in every sufficiently
large block. For $K\ge2d+2$, start with the forced prefix, take
$n=K-d-1$ further bits containing $s=\lceil K/\log_2 3\rceil-d$
ones, then append two zeros. Of the $\binom ns$ middle words,
at least $\binom ns/n$ work. To see this, give each 1 height
$1-t$ and each 0 height $-t$, where $t=1/\log_2 3$. Rotate
the middle word so its heights stay above the chord joining
its endpoints, by cutting at a minimum after subtracting the
linear trend. Both endpoints including the initial prefix have
positive height. The height at $K$ is less than 1, so the two
zeros force a crossing by $K+2$. This is within the free-word
window since $d\ge2$. As $m\ge2^K$, these are genuine first
drops at $K+1$ or $K+2$. By Stirling the construction already
gives a constant fraction, depending on $p$, of the order of
magnitude in [the counting proof](Power-descent-fourier.md).

## 2. Eliminating infinite families by the bits of the exponent

[Python checker](../experiments/sparse_power_descent.py) · [Exact output](../experiments/sparse_power_descent_results.json)

Define the signed weight of $m$ as the minimum number of terms
$\pm2^b$, $b\ge0$, adding to $m$. A run of binary ones from
positions $i$ through $j$ equals $2^{j+1}-2^i$. Three runs
therefore cost at most six terms.

**Computer-assisted theorem.** The following maxima are over all
positive exponents of signed weight at most six.

| Base | Sharp maximum of $\tau(p^m)$ | One attaining exponent |
|---:|---:|---|
| 3 | 528 | $-1+2^2-2^{39}+2^{59}+2^{80}+2^{184}$ |
| 7 | 356 | $1+2^2-2^5-2^8-2^{28}+2^{105}$ |
| 11 | 460 | $1+2^2+2^{20}-2^{46}-2^{91}+2^{210}$ |
| 19 | 528 | $-1+2^7-2^{27}+2^{103}+2^{143}+2^{155}$ |

**Why the check is finite.** It suffices to consider nonadjacent
signed digits. Cancel opposite terms and combine repeated equal
terms. At the lowest adjacent pair, opposite signs collapse to
one term. Equal signs $s$ can be replaced by
$-s2^b+s2^{b+2}$, combining any new repeats upwards. The
lowest adjacency strictly increases and the number of terms never
increases. With at most $w$ distinct positions, a top bit at $u$
leaves absolute value at least $2^{u-w+1}$ even under maximal
cancellation. Thus for fixed $m$ the process must terminate.

Read the resulting digits upwards from the least significant
end. Suppose their current signed sum is $r$ and the next nonzero
position is $b$. Then $v_2(m-r)=b$. Compute the first crossing
$J$ of $3^{S_j}<2^j$ on the parity word of $p^r$, using modular
inverses if $r<0$. The completion agrees for exactly $d+b$
decisions. Moreover a positive completion satisfies $m\ge2^{b-1}$
by nonadjacency. Therefore if

$$
 b>\max\{J-d-1,\lceil\log_2 J\rceil\},
$$

all such completions must drop by $J$. Only finitely many lower
positions remain for recursion. At a positive prefix terminated
as a complete exponent the checker verifies descent directly when
$r<J$. Both signs are allowed at intermediate digits. The final
highest digit of a positive integer must be positive.

In the Python code the local variable named `d` is $v_2(p^2-1)$,
which equals $d+1$ in the notation of this proof.

The checker found a crossing at every visited prefix within its
precision of 560 decisions. An unresolved prefix would raise an
error. It uses blocks of ten binary decisions, checking every
interior crossing, and independently replays each attaining
exponent. The same answers were obtained with 640 decisions
and blocks of eight.

**A restriction on any survivor outside these families.** For
base 3, a never-dropping exponent would require at least seven
nonadjacent signed digits. Its first six occupied positions
$0=b_1<b_2<\cdots<b_6$ would have to obey

$$
 b_2\le2,\quad b_3\le56,\quad b_4\le105,\quad
 b_5\le248,\quad b_6\le416.
$$

Indeed the maximum prefix crossings at weights 1 through 5 are
5, 59, 108, 251, 419, including negative prefixes. The range
test below already implies $m>2^{40}$, so the size condition
$m\ge J$ holds throughout these five levels. Missing any one
cutoff forces a drop. In particular the exponent would have to
be 3 modulo 8. A low signed digit $+1$ would give $m\equiv1$
modulo 4, forcing the first four decisions of 3 itself, which
drop by step four. The remaining possibility starts at $-1$
with the next digit at position 2.

## 3. Checking all exponents in large consecutive ranges

[Range checker](../experiments/exponent_range.cpp) · [Histograms](../experiments/exponent_range_results.txt) · [Independent audit](../experiments/check_power_ranges.py) · [Audit results](../experiments/check_power_ranges_results.json)

| Base | Exponents from 1 through | Missed $\lfloor\log_2 m\rfloor$ | Largest first drop | Least exponent attaining it |
|---:|---:|---:|---:|---:|
| 3 | 1,099,511,627,776 | 5,274,240,885 | 673 | 363,213,955,315 |
| 7 | 34,359,738,368 | 455,590,537 | 555 | 23,246,792,509 |
| 11 | 34,359,738,368 | 227,795,273 | 501 | 33,575,193,349 |
| 19 | 34,359,738,368 | 227,795,273 | 466 | 1,281,027,559 |
| 23 | 34,359,738,368 | 455,590,537 | 479 | 11,657,379,207 |

The old deadline is zero at $m=1$. The table includes that case.
For the record at base 3, there are 424 odd inputs. The last
two multipliers are $3^{424}/2^{672}>1$ and
$3^{424}/2^{673}<1$. The replay also checks every earlier
potential crossing.

### Reproduction

Use a 64-bit Linux environment with GCC, OpenMP and GMP.
From the repository root run

```bash
set -e -o pipefail
g++ -O3 -std=c++17 -fopenmp experiments/exponent_range.cpp -lgmpxx -lgmp -o /tmp/expcert
export OMP_NUM_THREADS=6
{
    /tmp/expcert 3 40
    for p in 7 11 19 23; do /tmp/expcert "$p" 35; done
} | cmp - experiments/exponent_range_results.txt
python3 experiments/sparse_power_descent.py | cmp - experiments/sparse_power_descent_results.json
python3 experiments/check_power_ranges.py | cmp - experiments/check_power_ranges_results.json
```

At depth $r$ the low $r$ bits of the exponent fix $j=r+d$
decisions. The two children differ by $2^r$ in exponent. Given
the low 128 bits of the start $x$ and those of $T^j(x)$ through
precision $128-j$, the other child $x'$ can be evaluated by

$$
 T^j(x')-T^j(x)=3^{S_j}(x'-x)/2^j .
$$

The numerator is divisible by $2^j$ before division. Unsigned
128-bit arithmetic implements the needed residues. When a node
crosses the slope threshold, all its exponent completions are
counted at once. At full depth $K$ the remaining candidates have
only one exponent each. If needed the checker recomputes from
scratch modulo $2^{1024}$, failing on any unfinished path.
Every $m\le1024$ is separately checked against actual values.
Thus the use of the slope threshold for all larger $m$ is exact.

For the independent audit, at length $j\ge d+1$ count the
positive-prefix words with forced prefix $1^d0$, by updating
counts for each possible number of ones. Discard a word at the
first $3^{S_i}<2^i$. For $j\le K+d$ each such word occurs
$2^{K+d-j}$ times among $1\le m\le2^K$. The same holds in the
dyadic block beginning at $2^K$. Shorter prefixes are counted
directly. This checks the entire first part of each histogram
and counts exactly how many missed their own dyadic deadline.
The audit replays the smallest exponent in every nonempty
histogram row in Python, grouping successive divisions after
each odd input. The full range claim still uses the exhaustive
tree computation.

## 4. Remaining gap

The finite ranges and the infinite signed-digit families leave
exponents with dense low bits beyond the verified range. The
analytic estimate limits how many of those can still be waiting,
but it does not exclude a single exponent whose orbit never
falls below its start. No novelty or formal verification is claimed.
