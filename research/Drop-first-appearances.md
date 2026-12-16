# Where a first-drop family first appears

16 December 2026 · [Exact checks](../experiments/drop_first_appearances.py)
· [Prime positions](Drop-prime-indices.md) · [All lifts](Drop-gap-distribution.md)

Order starts $x>1$ on the positive number line. Use shortened bits,
with $1$ sending odd $x$ to $(3x+1)/2$ and $0$ halving even $x$.
One family has **one specified first-drop word**. Take only its
**first** member $a$ and the resulting landing $d$. There are many
different families at the same length. We distinguish the very first
among all of them at the end.

## 1. A distribution theorem with no free lift

Put $\alpha=\log_2 3$, $k=\lceil s\alpha\rceil$, $U=2^k$,
$V=3^s$, $h=k+s$. Give equal weight to each infinite family with
$s$ ones and $k$ shortened bits. As $s\to\infty$,
$$
                  (a/U,\ a\bmod M,\ d\bmod M)
$$
tends to the product of the uniform laws on the unit interval and
the two residue coordinates, for every fixed $M$ coprime to six.
This also holds with $d$ replaced by the gap $a-d$. Quantitatively
there is an absolute $c>0$ such that, with
$B=\exp(c\log k/\log\log k)$, for every such $M\le B$, residues
$r,t$ and interval $I\subset[0,1]$,
$$
 \Pr(a/U\in I,\ a\equiv r,\ d\equiv t\bmod M)
                  = |I|/M^2 + O(B^{-8}).                        \tag{1}
$$
The estimates concern the limit, and the constants can be very poor.
In particular these statements give no numerical cutoff for $s$.

There is no averaging over the other members $a+Uj$. The previous
[all-lifts estimate](Drop-gap-distribution.md) uses that freedom.
Here we must control which representative is first.

**Positions.** Number the $R$ families by increasing $a$, starting
at one. Uniformly in these positions $i$, $i/R=a_i/U+o(1)$ by the
distribution function in (1) and the negligible exceptional tail
below. Thus any fixed positive-width window in the normalized ranks
contains every prescribed fixed pair of residue classes with the
same limiting frequencies. This holds even for windows at the
beginning. It does not settle rank one or sparse prime ranks.

For any fixed finite chain of primes $\ge5$ under $p\mapsto P(p)$,
$P$ the one-based prime sequence, the first starts, landings or gaps
can therefore have any prescribed residues at all these primes and
fixed powers, subject to $a-d$ being their difference. This includes
lengths where the whole chain divides $U-V$.

## 2. Admissible words and two freely interchangeable blocks

For a prefix of length $j$ and weight $t$ define its height as
$t\alpha-j$. The admissible words have every proper nonempty
prefix height positive. These are exactly the infinite families:
the final slope is below one, while a contracting proper prefix would
bound the allowed starts. Write $C$ for the word's offset so that
$Ud=Va+C$. Its starting parity residue is
$x=(-C/V)\bmod U$, taken in $[0,U)$. Parity lifting gives all starts
from this residue with $(U-V)a>C$ and $a>1$.

We can replace $a$ by $x$ at exponentially small cost in probability.
Indeed $C/V\le s/3$ by the positive heights before the ones.
By the [two-sided logarithmic estimate](Drop-reset-height.md),
$(U-V)/V\gg s^{-11}$, so exceptions have $x=O(s^{12})$.
Distinct words have distinct parity residues. There are at least
$2^{\lfloor(s-1)/2\rfloor}$ words by the
[110/101 construction](Drop-prime-indices.md). Moreover $a\le U+O(s^{12})$.

Split the first $\lfloor\sqrt k/10\rfloor$ disjoint five-bit blocks
starting at bit zero. The pair
$$
                         11101,\quad 11011
$$
has strictly positive partial heights and the same total height
$4\alpha-5>1$. Replacing the first by the second in block $j$ with
$t_j$ ones preceding it adds
$$
                       D_j=2^{5j+2}3^{s-t_j-3}
$$
to $C$. These switches are independent fair choices conditional on
the word with each occurrence of either block marked and its
orientation erased. All $t_j$ are retained.

**Uniform probability of a mark.** At any of the indicated block
starts, conditional on any admissible past with a completion, the
probability of a mark is bounded below by an absolute constant.

Here are details. Sample independent bits with probability $1/\alpha$
of a one, conditioned on admissibility and the final count. This is
the uniform word law. Height increments have mean zero and absolute
value at most one. At the block let current height be $y$, remaining
length $n\asymp k$, and prescribed end height $-\beta\in(-1,0)$.
Then $0\le y=O(\sqrt n)$. The unconditioned probability of a legal
completion from there is $O((1+y)n^{-3/2})$. Split the $n$ steps in
thirds. Survival on the first third costs at most $O((1+y)/\sqrt n)$.
Reading backwards from the prescribed end, the last third costs
$O(1/\sqrt n)$ for survival, by starting the reversed walk at zero
instead of $-\beta$. Given these two pieces, the middle count costs
$O(1/\sqrt n)$ by the binomial maximum.

For the survival bound, stop the centered walk at its first strict
exit from $[0,\sqrt n]$. The probability of upper exit is at most
$(1+y)/\sqrt n$ by the stopped mean and the overshoot bound.
The stopped second moment equals $y^2$ plus the variance per step
times expected duration, giving expected duration
$O((1+y)\sqrt n)$ by the upper exit probability. Stopping is
integrable by considering runs of same-sign steps. Markov's
inequality gives the bound, trivially also for $y>\sqrt n$.

For a matching lower bound **with a mark**, fix the next block to
11101 and the last bit to zero, paying constant probability.
In the $n-6$ intervening bits the required count is within
$O(\sqrt n)$ of its mean, hence has probability $\gg n^{-1/2}$
by Stirling's formula. Read those bits backwards with negated
increments, starting at height $1-\beta>0$. Their total gain is
$G=y+4\alpha-5-(1-\beta)\gg 1+y$. At least $\lceil G\rceil$ of
their cyclic shifts have all partial sums positive. Indeed extend
the reversed sequence periodically in both directions with cumulative
gain $G$ per period. The minimum of partial-sum heights from index
$j$ onward increases by $G$ over a period. Each strict increase
when passing from $j$ to $j+1$ is at most one and gives a good shift
starting at $j$. Cyclic invariance conditional on the count proves
the lower bound $\gg(1+y)n^{-3/2}$, and hence the claim.

## 3. Detecting a residue at the first representative

Lift $x$ to $z$ in $[0,MU)$ satisfying $z\equiv0\bmod M$ and
$z\equiv x\bmod U$. Consider the character
$$
                      f z/(MU)+bC/M\pmod1,
       \qquad |f|\le k,\quad 0\le b<M\le k,
$$
excluding $(f,b)=(0,0)$. A switch at $j$ increments it by
$$
 \theta_j=f\,[-D_j(MV)^{-1}]_U/U+b D_j/M\pmod1 ,
$$
where brackets reduce modulo $U$. Compute this prospective increment
**before** seeing the block, even where there will be no mark.
With $K_j=k-5j-2$ it satisfies
$$
 3^{t_{j+1}-t_j}\theta_{j+1}=32\theta_j\pmod1,\qquad
 Z_j=M2^{K_j}\langle\theta_j\rangle\in\mathbb Z,\qquad
 3^{t_j+3}Z_j=-f+A_j2^{K_j},                                 \tag{2}
$$
where angle brackets denote the centered representative and
$|A_j|\ll M3^{5j+3}+|f|$. The identities follow directly from
$D_j$. For $f\ne0$ the last expression is nonzero for large $k$
by $2^{K_j}>k$. For $f=0$, $bD_j/M$ is nonintegral since
$(M,6)=1$ and $0<b<M$.

Take $\epsilon=1/600$. On an interval of indices $j$ through $l$
where every $\|\theta_i\|<\epsilon$, the first identity in (2)
is exact on centered representatives since
$(3^5+32)\epsilon<1$. Thus $Z_j=3^{t_l-t_j}Z_l$ and
$$
             t_l+3\le v_3(-f+A_j 2^{K_j})
                    \ll (j+1+\log k)\log k.                   \tag{3}
$$
The last inequality uses [Yu's valuation bound, Theorem 4](https://pub.math.leidenuniv.nl/~evertsejh/linearforms.pdf)
at the fixed prime 3. Remove common powers of 3 from $A_j,f$.
Unequal valuations or zero terms are immediate. Otherwise use the
rational bases $2,A_j/f$ with exponents $K_j,1$ in the bound for
$(A_j/f)2^{K_j}-1$, omitting a base equal to one. Their logarithmic
heights are $O(1)$ and $O(j+1+\log k)$.

Since $t_l\ge 5l/\alpha$, (3) forces at least
$\gg\log k/\log\log k$ indices with $\|\theta_j\|\ge\epsilon$.
Indeed the first such index is $O(\log^2 k)$ and subsequent gaps
including the trailing run grow at most by the recursion
$j_{\rm next}\le C(j+1+\log k)\log k$, up to the end of the
tested blocks.

After averaging over orientations, the absolute character average
is bounded by the expectation of $\rho^N$ with
$\rho=\cos(\pi\epsilon)<1$ and $N$ the number of these detected
indices carrying a mark. Detection is predictable from the past.
If the lower bound for conditional mark probability is $p_0$,
then $\rho^N/(1-p_0(1-\rho))^L$ over successive blocks has
expectation at most one, where $L$ is the number of detections
so far. This follows by conditioning at each step. The deterministic
lower bound on $L$ therefore bounds every nontrivial character
average by $\exp(-c_0\log k/\log\log k)$ for an absolute $c_0>0$.

Apply finite Fourier inversion in $C\bmod M$ and the
[Erdős–Turán interval inequality](Drop-prime-boxes.md) through
frequency $k$ to the restricted measure on $z/(MU)$. The total
error is $O(k^{-1}+\log k\exp(-c_0\log k/\log\log k))$.
For $x\equiv r\bmod M$, $z=x+jU$ with one specified $0\le j<M$,
so $x/U\in I$ selects the interval $(j+I)/M$. For that residue,
$d\bmod M$ specifies $C\bmod M$ uniquely. Taking $c$ sufficiently
small and restoring the exponentially rare exceptions proves (1).

## 4. How long until a prime start appears?

Although each infinite family has infinitely many primes by Dirichlet,
almost every family has a long initial string of composite starts.
More precisely for **any** fixed shift $j\ge0$, uniformly in its
value even if it depends on $s$,
$$
             \Pr(a+jU\text{ prime})\ll\frac{\log\log k}{\log k}.
$$
Consequently for $H=o(\log k/\log\log k)$ the first $H$ members
are all composite with probability tending to one.

For a direct sieve set $Y=\lfloor B^{1/2}\rfloor$ and sum over
squarefree $d\le Y$ coprime to six, including 1. Define
$$
 F_d(n)=\prod_{p\mid d}\frac{1-p\mathbf1_{p\mid n}}{p-1},
 \qquad G=\sum_d 1/\varphi(d).
$$
These factors have absolute value at most one. On uniform residues,
$F_d,F_e$ are orthogonal for $d\ne e$, and $F_d$ has mean square
$1/\varphi(d)$, by CRT. By (1) modulo $\operatorname{lcm}(d,e)\le B$,
the average of $F_d F_e$ at $n=a+jU$ differs from the uniform one
by $O(B^{-6})$ after summing over both residue coordinates. The
negligible exceptional tail outside $[0,U]$ costs less. Hence
$\mathbb E(\sum_d F_d)^2=G+o(1)$. For prime $n>Y$ the sum is $G$.
Also $G\gg\log Y$ by grouping $1/m$ for $m\le Y$ coprime to six
by radical and extending each group's geometric series to infinity.
There are at most $Y$ exceptional words with $n\le Y$. This proves
the bound and its union-bound consequence.

## 5. The very first member of a length

Let $A_h$ be the first integer of ordinary first-drop length $h$
and $B_h$ the one-based index of the first prime of that length.
The preceding theorem does not predict these extreme order statistics.
For example $A_{91}=31$ and $B_{91}=11$, whereas $A_{96}=27$
and $B_{96}=2785$ with $P(2785)=25243$. The first two starts of
length 96 are 27 and 19903, both composite. The starts 27 and 31
land together at 23 despite the large difference in first prime
indices. At $s=13$ (ordinary length 34) exactly 1175 of 8045
infinite families start with a prime, while 4349 begin with at
least four composites. The [checker](../experiments/drop_first_appearances.py)
verifies these first appearances and the two switch identities,
and reports small-level statistics. No prime-density conjecture in
shrinking residue classes or on one Collatz orbit is used.

## 6. Four first prime appearances merging onto one tail

The following are exact first appearances, checked by scanning
every integer from 2 through 34303. The class rank counts starts
of that specific length from one, including composites.

| Ordinary length | First start | First prime start | Its prime index | Its class rank | Shortened bits to 51455 |
|---:|---:|---:|---:|---:|---|
| 114 | 4255 | 24091 | 2680 | 3 | 1101111100 |
| 109 | 13439 | 27103 | 2972 | 7 | 1111100 |
| 104 | 6887 | 30491 | 3291 | 2 | 1101 |
| 99 | 1819 | 34303 | 3666 | 4 | 1 |

All four first drop to **20098**, after following the same final
60 shortened bits from 51455. This tail has 37 ones, so it takes
97 ordinary steps. These are two pairs of 110-related starts
whose paths then merge. Calling their starts $x_0,\ldots,x_3$ in
table order gives
$$
            8x_{j+1}-9x_j=5,\ 1,\ 5\quad(j=0,1,2).
$$

**The 5 edges.** The shortened prefix 110 occurs precisely for
$x\equiv3\bmod8$ and sends it to
$F(x)=(9x+5)/8$. All these prefix values exceed $x$. Provided
$F(x)$ has a first drop, its landing is also the first landing
from $x$, five ordinary steps later in duration, if and only if
that landing is below $x$. Equivalently, given a first drop from
$x$, the suffix starting at $F(x)$ must have no intervening value
below $F(x)$ before this landing. Since
$F(x)+5=9(x+5)/8$, exactly $\lfloor v_2(x+5)/3\rfloor$ full
consecutive 110 blocks start the word. This counts parity blocks,
with no promise of common landings. The earlier 27 and 31 obey
$F(27)=31$ and land at 23. Likewise $F(251)=283$ and these first
primes of lengths 44 and 39 both land at 244.

**The 1 edge.** For $x_1\equiv95\bmod128$ and
$x_2=(9x_1+1)/8$, the two words 1111100 at $x_1$ and 1101 at
$x_2$ merge because
$$
       \frac{243x_1+211}{128}=\frac{27x_2+23}{16}.
$$
The congruence gives the two parity words by substitution.
This is a meeting of two paths. A direct 110 from $x_1$ would
give a half-integer.

**What persists.** For every integer $u\ge0$, the starts
$$
                   x_j+9^j 2^{70-3j}u,\qquad 0\le j\le3,
$$
have the same respective words and a common first landing
$20098+3^{44}u$. Indeed the word lengths are $70-3j$ with
$44-2j$ ones, so parity lifting gives the landing formula. Every
proper prefix of each original word has slope above one and
each final slope is below one, as checked by integer powering.
This proves the first-drop claim on every lift. The four starts
still merge after the indicated prefixes since each prefix gains
the same increment $3^7 2^{60}u$ at the merge.

Each of the four linear forms is prime infinitely often, even
at a prescribed prime index residue class by the
[prime-index congruence theorem](Prime-index-meetings.md).
Moreover no finite list of primes can obstruct simultaneous
primality by divisibility. At 2 and 3 take $u\equiv0$, and at
every larger prime the four forms exclude at most four classes.
CRT combines these choices. There is no inference of infinitely
many simultaneous prime quadruples. The **first** prime records
in the table are the specific case $u=0$. A [different construction](Drop-prime-common-landing.md)
gives unboundedly many primes on one trajectory with the same
first landing, without the record condition.

## 7. Recursive prime positions up to nearly the last possible iteration

A consequence for actual prime indexing is stronger than the marginal
position statement in §1. With $R$ infinite families at this length,
let $P^d$ denote $d$ iterations of the one-based prime map. Choose
uniformly among the positions $P^d(j)\le R$ with $j\ge1$. For every
fixed $0<\epsilon<1$, the normalized first member
$$
                      a_{P^d(j)}/2^k
$$
is asymptotically uniform on $[0,1]$, even for varying depths
$d\le (1-\epsilon)\log R/\log\log R$. Beyond
$(1+\epsilon)\log R/\log\log R$ there are no such positions for
all sufficiently large $R$. All logs here are natural. This is
about **size** on the number line. It does not extend (1)'s residue
laws to these thin sets of positions, and says nothing about
primality of the values occupying them.

Indeed the number of surviving positions up to $X$ is exactly
$\pi^{\circ d}(X)$ with $\pi$ the prime-counting function. The
[prime number theorem with logarithmic error](https://personal.science.psu.edu/rcv4/Bombieri.pdf)
(use modulus one and partial summation) gives
$$
     \log\pi(e^u)=u-\log u+O(1/u).
$$
Write $L=\log R$ and compare the log counts starting at $R$
and at $tR$, fixed $0<t<1$. Until the stated lower depth limit
both stay above $\epsilon L/2$, since each step loses at most
$\log L+O(1)$. Their difference $e_j$ therefore changes per step
by $O_\epsilon((1+|e_j|)/L)$ by the mean value theorem. In
$O(L/\log L)$ steps the total change is $o(1)$ by iteration.
Hence $\pi^{\circ d}(tR)/\pi^{\circ d}(R)\to t$ uniformly in
those depths. The uniform rank approximation in §1 transfers
this to the first members. For the upper depth limit, until the
log count falls below $L/(\log L)^2$ the loss per step is at least
$\log L-2\log\log L-O(1)$. The remaining $O(L/(\log L)^2+1)$
steps suffice to reach zero count, since $\pi(n)\le(n+1)/2$
and $\pi(1)=0$.
