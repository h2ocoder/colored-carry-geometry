# Counting pairs of histories with the same ternary residue

16 December 2026 · [Exact integer certificate](../experiments/decode_collisions.py)
· [One-step decoding](Decode-entropy.md) · [Lower bound on mismatches](Decode-density.md)

Take a primitive positive rational return of least odd period $s$,
$2^{a_i} y_{i+1}=3y_i+h$, $x_i=y_i/h$, $m=\min x_i$,
$A_{i+1}-A_i=a_i$ and $A_{i+s}=A_i+N$. Use the common reduced
denominator $h$, prime to six. Use binary logarithms and set
$\alpha=\log 3$, $0<\delta=N-s\alpha\le1$. For any $0<\ell<s$
and integer $P$ put $t=\ell N-Ps$ and
$d_i=A_{i+\ell}-A_i-P$.

**Theorem.** Suppose
$$
              \Gamma=h\left(1+\frac{\max(1,|t|)}{s\delta}\right)
                       \le s^{1/200}.
$$
In each row below, more than $10^{-6}s$ indices satisfy at least
one of the two conditions, for sufficiently large $s$.

| Height | Alternative |
|---|---|
| $x_i>6m$ | $d_i=0$ |
| $x_i>9m$ | $d_i$ even |
| $x_i>9.5m$ | $|d_i|\ne1$ |

There is no requirement of coprime counts, an exponent cap,
a bound on the highest excursion, or a sign for $\ell\alpha-P$.
For integer cycles $h=1$. In particular, under the first height
bound at all but $o(s)$ sites, a near inverse shift cannot
mismatch almost everywhere. The third row is included as a
separate test on the magnitude. The alternatives do not exclude
a cycle that realizes them often.

## 1. A common clock for the two heights

Argue by contradiction for any row with height threshold $R$.
Suppose the union has probability at most $p=10^{-6}$ along a
sequence of returns with $s\to\infty$. All probabilities below
use a uniform random terminal index $i$. Write
$c_j=\log(1+1/(3x_j))$, so $\sum c_j=\delta$ and
$m\le s/(3\delta\ln2)$. We use the [entropy convention](Decode-entropy.md#1-signed-states-and-cost-convention)
that the cycle and counts are fixed. Identifying a terminal index
on a set of probability $1-u$ and returning a single null symbol
otherwise requires at least $(1-u)\log s$ bits of entropy.
Any $J$ preceding exponents specify $y_i\bmod 3^J$ by iteration.
Primitivity makes $y_i$ identify $i$ uniquely.

In fact $\delta<s^{-1/100}$ eventually. Otherwise
$hRm=O(s^{1.015})$ on a subsequence. Take
$J=\lceil1.016\log_3 s\rceil$ and send a terminal height flag
and the preceding $J$ exponents. This identifies every low
terminal. Each positive exponent of mean $u=N/s$ costs at most
$u\log u-(u-1)\log(u-1)<1.53$ bits by the geometric bound
since eventually $u<8/5$. This is impossible since
$1.016\cdot1.53<(1-p)\alpha$.
Consequently $|t|/s\le \Gamma\delta=o(1)$ as well.

Fix the width $W$ in the table below, always with $2^W>R$.
Choose a constant $0<\varepsilon<W-\log R$. Put
$$
 w_j=\log(x_j/m),\qquad
 f_j=\{w_0+\varepsilon+jN/s\},\qquad b_j=\lfloor f_j+N/s\rfloor.
$$
There are two integer levels $l_j,l'_j$ for each time, given by
$$
 f_j+l_j=w_0+\varepsilon+jN/s-A_j,\qquad l'_j=l_j-d_j,
 \quad A_0=0.
$$
They are periodic. The first expression differs from
$w_j+\varepsilon$ by at most $\delta$, since the difference
is $j\delta/s-\sum_{v=0}^{j-1}c_v$ over one period.
Similarly $f_j+l'_j=f_{j+\ell}+l_{j+\ell}-t/s$, so the error
for the second row is at most $\delta+|t|/s$. For large $s$,
levels are nonnegative, and at heights at most $Rm$ each
corresponding level is at most
$H_j=\lceil W-f_j\rceil-1$. At every step, including outliers,
$$
 a_j=b_j+l_j-l_{j+1},\qquad a_{j+\ell}=b_j+l'_j-l'_{j+1}.
$$
The clock $(b_j,H_j)$ over any window of $n$ steps has $O(n)$
possibilities since each fractional phase has only two relevant
cuts, at zero and $\{W\}$, with the next zero cut deciding the
carry. Thus sending the clock costs $O(\log n)$ bits.

## 2. The signed residue known halfway back

Use $K=4$ and define the dyadic rationals
$$
 Z_j=2^{K-l'_j}y_{j+\ell}-2^{K-l_j}y_j,\qquad
 F_j=2^{K-l'_j}-2^{K-l_j},\qquad
 2^{b_j}Z_{j+1}=3Z_j+hF_j.                                      \tag{1}
$$
Congruences at three are valid even when exponents of two
are negative. At a terminal with both heights low, $Z_i$ is
an integer. We have $y_i=O(s^2\Gamma)$ and
$|Z_i|=O(s\Gamma)$ there. Indeed the log ratio of the two
terms in $Z_i$ is $t/s-\ell\delta/s+\sum_{v=i}^{i+\ell-1}c_v$,
of magnitude at most $|t|/s+\delta$. Both terms are at most
$16hRm$. Use the preceding bound on $m$.

Take $B=40$, $k=B\lceil1.006(\log_3 s)/B\rceil$. Send the
clock throughout the preceding $2k$ steps, the flag for both
terminal heights low and, if so, the terminal levels. If either
height is high, the index may be discarded. Otherwise read
the preceding steps backwards as two successive groups of $k$,
each split into blocks of $B$. The exponent pairs and output
levels determine all earlier levels. The first group therefore
specifies $Z_i\bmod 3^k$ by (1), hence $Z_i$ exactly by the
size bound. Invert (1) for these steps to reach the earlier
boundary. During the second group we now know the exact output
$Z$ at each block, in particular its residue divided by $h$
modulo $3^B$. Finally $3^{2k}>hRm$ and we know $y_i$ by
the first row exponents. The resulting entropy is at least
$(1-2p)\log s$.

## 3. Counting the ambiguity of a block

Flag a block if either row exceeds the height threshold at
any of its $B+1$ sites or a discrepancy at its $B$ input sites
satisfies the alternative in the theorem. Its probability is
at most $q=2(B+1)p$ by the union bound. On an unflagged block
send the word $U$ of $B$ input level pairs. It must satisfy
the table's restriction throughout. Given its clock $C$,
the word determines $r=Z_{\rm out}/h\bmod 3^B$ by (1).

For this count impose positivity of both exponents between
successive levels. At the last step allow terminal levels
$(0,0)$, the least restrictive possibility. This only enlarges
the list of input words, and the residue uses only input levels.
Write $n_r$ for the multiplicity of a residue on that list and
$\mathcal E_C=\sum_r n_r^2$ for the number of ordered pairs
of words with equal residue.

| Restriction on $l-l'$ | $W$ | Maximum $\mathcal E_C$ over clocks |
|---|---:|---:|
| Nonzero | $53/20$ | 3463032663475653064 |
| Odd | $16/5$ | 5217860516251301664 |
| Magnitude one | $13/4$ | 7018389423902396400 |

For the exact count start the two copies with both terminal
levels zero and output difference $v=0$. At each reverse step
choose the two allowed predecessor pairs and replace $v$ by
$$
                 (2^b v-F+\widetilde F)/3
$$
only if integral. This is (1) for the normalized difference.
The test is necessary and sufficient. An output difference
divisible by $3^B$ can be replaced by zero through $B$ inverse
steps without affecting integrality. Conversely reaching an
integer at the initial time makes forward iteration from two
equal initial values give output difference divisible by $3^B$.
Accumulate multiplicities with the same four levels and $v$.

For fixed $B$ all possible clocks for sufficiently large $s$
occur among those calculated with slope $\alpha$. The cyclic
order of the cuts at $-j\alpha$ and $W-j\alpha$ modulo one
for $0\le j\le B$ is stable under $N/s\to\alpha$, since
$\alpha$ is irrational and $W$ rational nonintegral. The cuts
themselves use the intervals on their right. For $W=P_0/q_0$
the checker represents a phase $f$ by $2^{q_0 f}$, multiplying
by $3^{q_0}$ and reducing by powers of $2^{q_0}$. All cut
comparisons are rational. It uses 82 starts per row, checks
the reverse count against direct histograms at length four
and certifies $\log\mathcal E_C\le B\alpha-3/4$ whenever
the count is positive.

## 4. Why counting pairs suffices

Condition on an unflagged block and its own clock $C$. In the
first group its entropy cost is at most $H(U)$, and in the
second at most $H(U\mid r)$, in this conditional distribution.
The marginal block laws are identical by cyclic translation,
including the clock because it is periodic and indexed by $j$.
The two costs sum to at most
$$
 H(r)+2H(U\mid r)\ \le\ H(r)+2\mathbb E\log n_r
                         \ \le\ \log\mathcal E_C.
$$
The last step compares the residue law to $n_r^2/\mathcal E_C$.
This does not require that residues be uniformly distributed.
Additional known data, including the terminal success flag,
can only reduce conditional entropy on average. More explicitly,
the costs on successful starts weighted by their probability
are bounded by the unconditional costs above by including the
nonnegative conditional costs for discarded starts as well.
The residue is defined on the full distribution even though
only successful starts need decode it.

A flagged block sends its actual $2B$ positive exponents.
Each has unconditional mean below $8/5$, so at flag probability
$u\le q$ the weighted cost per entry is at most
$u\log(5/u)\le q\log(5/q)$. Each flag costs at most
$q\log(3/q)$. The initial clock and flags outside the blocks
cost $O(\log k)$ bits. Consequently
$$
 (1-2p)\log s\ \le\
 k\left(\alpha-\frac{3}{4B}+4q\log(5/q)+
           \frac{2q}{B}\log(3/q)\right)+O(\log k).
$$
Both logs in the error terms are below 16. Even replacing
$\alpha$ by $8/5$ in the difference of the limiting upper and
lower bounds after multiplication by $\alpha/\log s$ gives
a strict contradiction. The checker verifies these margins.
The finite calculation certifies the block bound. The transfer
to cycles is asymptotic, with no numerical onset asserted.
