# Very high excursions can pass every pairwise spacing test

[Exact checks](../experiments/drop_free_excursions.py) ·
[Prime controls](Drop-control-periods.md) ·
[Integer period estimate](Drop-elementary-period.md)

In a positive integer orbit, two different states with $u$ common
future parity bits differ by a multiple of $2^u$. A common past
containing $v$ multiplications by three supplies another factor
$3^v$. Thus the difference has absolute value at least $2^u3^v$.
Does a very high excursion have to violate this test somewhere?

**Theorem.** There are positive rational Collatz cycles of odd
denominator, with least odd periods $s\to\infty$ and minima
$m\to\infty$, having all the following properties.

1. For every $R\ge1$ at most $O(1+\log R)$ states lie at or
   below $Rm$, with an absolute constant. In particular, above
   each fixed multiple of the minimum the proportion tends to one.
2. For **every pair** of distinct states, including even states,
   $$
          \boxed{|x-y|\ge s^{1/20}
               2^{v_2(x-y)}3^{v_3(x-y)}.}                     \tag{1}
   $$
   These are the actual valuations of the rational difference.
   They include any extra divisibility beyond the common past.
3. For $X=\lfloor c\sqrt{\ln s\,\ln\ln s}\rfloor$ with an
   absolute $c>0$, put $k_p=\lceil X/\log_2 p\rceil$.
   Every prime $5\le p\le X$ divides the raw denominator
   $D=2^N-3^s$ to order at least $k_p$ and cancels completely
   on reduction. The residue of $m$ modulo each $p^{k_p}$
   can be prescribed, for example from a fixed list of
   $p$-adic integers, one for each prime.
4. A genuine positive integer trajectory agrees in parity with
   the cycle for at least $c'\ln s$ shortened steps both ways
   around $m$, for an absolute $c'>0$. Throughout this window
   the corresponding states differ by less than $s^{-1/5}$
   and agree modulo $p^{k_p}$ at every prime $p\le X$,
   including 2 and 3.
5. The reduced denominator exceeds $2^{s/25}$. None of these
   cycles is integral.

The construction does not impose any avoidance condition on
first drops to shared landings. Its purpose is to separate the
pairwise spacing tests and local integrality from full closure.
The same proof gives exponentially many distinct choices at
suitable fixed counts.

Use the shortened map $T(x)=(3x+1)/2$ for odd inputs and
$T(x)=x/2$ for even inputs. A rational with odd denominator
has the parity of its reduced numerator. Write $\alpha=\log_2 3$.
A nonempty parity word with $j$ ones in $l$ bits has height
$j\alpha-l$. All logarithms in exponents of 2 below are binary.

## 1. An elementary two-sided bound

For positive integers $j$ and integers $l$ we will use
$$
                       |j\alpha-l|\gg j^{-40}.                 \tag{2}
$$
Here is a two-sided version of the
[integer period argument, §§2–3](Drop-elementary-period.md).
The extra factor $x$ in the negative case changes the sign
of the log coefficient without changing either integral sign.

It suffices to consider $j<l<2j$. Let $k$ be the least
positive odd integer with $10^k\ge j^2$, and put
$$
 d=11k,\qquad
 P(x)=(x-2)^{7k}(x-3)^{11k}(x-4)^{4k}=\sum_i c_i x^i,
 \qquad L=2^{7k}\operatorname{lcm}(1,\ldots,d).
$$
Write $\Lambda=l\ln2-j\ln3$ and choose $e=0$ if
$\Lambda>0$, $e=1$ otherwise. Define
$$
 I_a=\int_a^{a+1}\frac{x^eP(x)}{x^{d+1}}\,dx,\qquad
 S=(l-2j)I_2+(l-j)I_3 .
$$
Then $I_2<0<I_3$ and $S>0$. Its logarithmic term is
$c_{d-e}\Lambda$, strictly negative in either case since
$c_d<0<c_{d-1}$. We have
$$
                  (d+1)L(S-c_{d-e}\Lambda)\in\mathbb Z_{>0}.
$$
Indeed the power denominators $|i+e-d|$ divide
$(d+1)\operatorname{lcm}(1,\dots,d)$. At negative powers
the endpoint denominators are no larger in divisibility
than at $e=0$. The original clearing works because $c_i$
contains at least $15k-2i$ factors of two and $11k-i$
factors of three when those counts are positive.

Use the estimates proved in the cited argument, with
$A=128(3.025)^{11}$ and $C=5^7 6^{11}7^4/3^{11}$.
They give $L<A^k$, $A(4.023\cdot10^{-9})<1/10$,
$AC<10^{19}$ and
$|P(x)|/x^d\le(4.023\cdot10^{-9})^k$ on $[2,4]$.
Evaluating at $-3$ gives $|c_{d-e}|\le3C^k$.
Consequently $(d+1)L S\le 4(d+1)j/10^k<1/2$ for
sufficiently large $j$. The positive integer above now gives
$$
           |\Lambda|>\frac1{6(d+1)10^{19k}}\gg j^{-40},
$$
using $10^k<100j^2$ and $d=O(\ln j)$. Irrationality handles
finitely many small $j$. This proves (2).

## 2. A family with independently variable bits

Choose arbitrarily large $q$ with a reduced approximation
$r/q$ satisfying $|\alpha-r/q|<1/q^2$, supplied by the
pigeonhole argument. Put $L=\lceil\log_2 q\rceil$.
We will choose counts
$$
 q\le s\le q^2,\qquad \Delta=N-s\alpha\asymp q^{-1/4},
 \qquad \Delta>0 .                                             \tag{3}
$$
For now consider every pair in the broad range $q\le s\le q^2$,
$0<N-s\alpha<1/100$. Write $s=10t+r_0$ with $0\le r_0<10$.
Use $t$ tiles in the following order, inserting $r_0$ ones
between the rising and falling parts.

| Tile | Number of tiles | Shortened word | Height |
|---|---:|---|---:|
| Rising | $t-b$ | $S\,1^7 0^4$ | $10\alpha-15$ |
| Falling | $b=N-s-5t$ | $S\,1^7 0^5$ | $10\alpha-16$ |

Here each $S$ independently stands for 1101 or 1110.
Both counts of tiles are positive and bounded below by a
positive constant times $s$ for large $q$. Each tile has ten
ones, and the total length is exactly $N$. Each nonempty
proper prefix has positive height. Write
$$
         u=10\alpha-15>0.8,\qquad v=16-10\alpha>0.15.
$$
The full word has slope $2^{-\Delta}<1$ and positive intercept.
Its fixed point is positive. Rotating to a designated odd
position gives a fixed equation with odd numerator and the
same odd denominator $D$, so all parity decisions hold.
The denominators stay coprime to six and are preserved.
For any arc with $j$ ones in $l$ bits the true log gain is
$$
   j\alpha-l+\delta,\qquad
   \delta=\sum_{x\ \mathrm{odd\ input\ on\ arc}}
                   \log_2(1+1/(3x)),\qquad 0\le\delta\le\Delta.
                                                                    \tag{4}
$$
Indeed the sum over a period is $\Delta$ by multiplication.
Each rising tile gains at least $u$, and each falling tile
loses at least $v-\Delta>0.14$. All interior states exceed
their tile's initial state. Hence the initial point $m$ is
the unique minimum, and this is a least period. The height
changes per tile prove the count below $Rm$ in the theorem.

## 3. Controlling actual powers of two and three

Use two independent sequences of fair switches, one for rising
tiles counted from the start, one for falling tiles counted
backwards from the end. The same sequences supply the words
for all the possible counts. Only finitely many switches
are needed at a given $q$.

**Pair estimate.** Fix the counts and two different indices.
For $10\le h\ll L$, at either $p=2$ or $p=3$ the probability
that $v_p(x-y)\ge h$ is at most
$$
                             O(2^{-h/16}).                      \tag{5}
$$
To see this, orient the arc from $x$ to $y$ so that it contains
at least $s/2$ ones. This choice can be made after exposing the
tiles containing the endpoints. The complementary arc has
$k\ge1$ bits and $d$ ones. If $d=0$, then $x=y/2^k$,
$k\le5$, and $y$ is a unit at three, so
$v_3(x-y)=v_3(2^k-1)<10$. All states are units at three
by their most recent odd step.

Consider a whole unexposed switch in the long arc. Let $i$
be the number of bits before that switch on the arc and
$j$ the number of ones after the four switch bits. Flipping
it changes the long arc's offset numerator by
$\pm4\cdot2^i3^j$, independently of all other switch choices.
Solving the two arc equations gives the change in $y-x$ as
$$
                 \pm\frac{4\cdot2^i3^j(2^k-3^d)}{D}.           \tag{6}
$$
Its binary order is $i+2$. For $d>0$ its ternary order is
$j$. In either case the orders for different whole switches
are distinct. For each test there are at least $h/16-O(1)$
unexposed switches of order below $h$. Use the first $h-2$
bits of the long arc for 2, and the last $h$ bits for 3.
Only the two boundary tiles, the exposed tiles and at most
nine summit bits need be discarded.

With every other switch fixed, at most one setting of the
selected switches can succeed. Two settings differ by a sum
with a unique term of smallest order, strictly below $h$.
This proves (5). In particular the estimate does not assume
that a ternary coincidence comes only from a common past.

**Two simultaneous bounds.** Call the first $100000L$ rising
tiles and the last $100000L$ falling tiles the end regions.
With failure probability $o(q^{-1/10000})$ the following hold
for every allowed choice of counts at once.

* Both orders at every pair are below $2048L$.
* Both orders at every pair within the union of the two end
  regions are below $\lfloor L/32\rfloor$.

For the first assertion take the union bound in (5) over at most
$O(q^4)$ count pairs and $O(q^4)$ position pairs per word.
For the second, the residue of any state modulo $2^h$ depends
only on the next $h$ bits, by parity lifting. Modulo $3^h$ it
depends only on the past through the preceding $h$ ones, by
the affine formula. These bits are the same for the end regions
of **all** count pairs when indexed relative to the minimum.
Thus only $O(L^2)$ tests are needed and (5) gives failure
probability $O(L^2 q^{-1/512})$.

## 4. The real distances

Assume (3), $m\asymp q^{1/4}$ and both simultaneous bounds.
We verify (1) independently of the selection of the counts.

If both states are at most $q^{6001}$, they belong to the end
regions by the tile gains in §2. Join them by the short arc
near the minimum, allowing the arc to run across the seam.
It has $O(L)$ bits. By (2) its uncorrected log gain has absolute
value $\gg L^{-40}$, also true if there are zero ones.
By (4) the correction is $O(q^{-1/4})$, so
$$
                     |x-y|\gg q^{1/4}L^{-40}.
$$
Here we use $|x-y|\ge(\ln 2)\min(x,y)|\log_2(x/y)|$.
The product of the two prime powers is at most
$6^{L/32}=O(q^{0.081})$. This leaves more than the required
factor $s^{1/20}\le q^{1/10}$.

Otherwise $\max(x,y)>q^{6001}$. The global order bounds give
$2^{v_2(x-y)}3^{v_3(x-y)}\le6^{2048L}<q^{5500}$ eventually.
If $\min(x,y)<q^{6000}$ the distance is already sufficient.
In the remaining case join the two positions by the arc in
the linear order from the minimum to its return. Every state
on this arc is at least $2^{-20}\min(x,y)$, since tile
boundaries rise and then fall, and the spread within any tile
is at most 16 log units by (4). This includes arcs with both
ends on the same side of the summit. The correction along the
arc is $O(s q^{-6000})$, whereas (2) gives an uncorrected gain
of absolute value $\gg s^{-40}\ge q^{-80}$ up to a constant.
It follows that $|x-y|\gg q^{6000-80}$, as required.

Finally a common future of length $u$ forces divisibility by
$2^u$ in rationals with odd denominators, since the affine
numerator slope is odd. A common past with $v$ ones forces
divisibility by $3^v$ since denominators are prime to three.
Thus (1) subsumes the spacing tests based on the complete
common future and past.

## 5. Choosing the counts and an integer near the minimum

Take $Y=\lfloor c_0\sqrt{\ln q\,\ln\ln q}\rfloor$ and
$h_p=\lceil Y/\log_2 p\rceil$ for primes $p\le Y$.
Set
$$
 H=\prod_{p\le Y} p^{h_p},\qquad D_0=4^H-3^H,
 \qquad b_p=v_p(D_0)\quad(5\le p\le Y),
$$
$$
 M=\prod_{5\le p\le Y}p^{b_p+h_p},\qquad J=HM .
$$
As in [the prime controls, §3](Drop-control-periods.md),
$p-1\mid H$ and
$b_p=v_p(4^{p-1}-3^{p-1})+h_p\ge h_p+1$.
The elementary bound $O(Y/\ln Y)$ on the number of primes
through $Y$ proved there gives $\ln J=O(Y^2/\ln Y)$.
Choose the absolute constant $c_0$ small enough that
$$
                         J\le q^{1/10000}.
$$
In particular, for
$$
                   s\equiv H,\qquad N\equiv2H\pmod J,          \tag{7}
$$
Euler's theorem gives $D\equiv D_0\pmod M$. Apply it separately
at each $p^{b_p+h_p}$, whose totient divides $J$ since $p-1\mid H$.
We can prescribe any residues $z_p$ modulo $p^{h_p}$ at
the minimum by requiring the full offset $C$ to satisfy
$$
             C\equiv D z_p\pmod{p^{b_p+h_p}}
                       \quad(5\le p\le Y).                     \tag{8}
$$
This is one residue modulo $M$. The smaller cutoff $X$ in
the theorem is covered by taking $c$ sufficiently small,
since $q\le s\le q^2$.

### First choose the two ends

Expose the first $200000L$ switches on each of the two sequences
in §3. They will specify the counts, before the remaining
switches are used for (8). Write $h(i)$ for the height of the
first $i$ bits. From the offset formula, summing over zero-based
positions of ones,
$$
               m=\frac{\frac13\sum_{i:\,w_i=1}2^{-h(i)}}
                           {2^\Delta-1}.                       \tag{9}
$$
At the initial exposed end let $W_+$ be that part of the
numerator. At the terminal exposed end let $W_-$ be that
part divided by $2^\Delta$. Both numbers depend only on
the exposed bits. Indeed $-h(i)-\Delta$ is the height of
the suffix beginning at $i$. Uniformly for the broad count
range of §2,
$$
     \frac13\sum_{i:\,w_i=1}2^{-h(i)}
           =W_+ + 2^\Delta W_- + O(q^{-100}).
$$
Both $W_+,W_-$ are bounded above by absolute constants by
summing geometric series in the tile gains. Also $W_+\ge1/3$.
For the omitted terms even the smallest height exceeds
$0.14\cdot200000L-1$ by the rise and fall of the uncorrected
tile heights, and there are at most $q^2$ terms.

Put $w=\lfloor L/10000\rfloor$. Use the Chinese remainder
theorem to choose an integer $n\in[q^{1/4},2q^{1/4}]$ with

* $n\equiv z_p\pmod{p^{h_p}}$ for $5\le p\le Y$,
* the same residue as the minimum modulo $2^{h_2+w}$
  and modulo $3^{h_3+w}$.

The last two residues are already specified by the exposed
ends, by the same local argument as in §3. The modulus
$H6^w$ is eventually smaller than the interval length.

### Now choose the totals

Aim for
$$
          \delta=\log_2\frac{n+W_+}{n-W_-}\asymp q^{-1/4}.
$$
Choose $s=H+Jt$ and $N=2H+Jv$ with $q\le t<2q$ such that
$$
                       |N-s\alpha-\delta|\le3J/q.
$$
Indeed $tr/q$ runs through a regular grid modulo one and
$|t\alpha-tr/q|<2/q$. Aim for $(2H-H\alpha-\delta)/J$
modulo one and take $v$ to remove the integer part.
This choice gives (3), (7), and determines the tile counts.
All previously exposed tiles fit since their number is
$O(\log q)$ at either end.

The function $(W_++2^x W_-)/(2^x-1)$ equals $n$ at
$x=\delta$ and has derivative $O(q^{1/2})$ between
$\delta$ and $\Delta$. Thus (9) gives, uniformly in the
unexposed switches,
$$
                   |m-n|=O(q^{-1/2}J)<q^{-0.49}.
$$
This supplies the minimum estimate used in §4.

### The integer trajectory

Assume (8) holds. Starting at $n$, follow the next $w$ bits
forward and the preceding $w$ bits backward. The forward
steps are legitimate by the binary congruence. At each reverse
step the appropriate formula is $2x$ or $(2x-1)/3$.
The ternary congruence ensures integrality of the latter,
and its output is odd. Thus these reverse steps give actual
predecessors. At most one binary digit is lost per forward
step and at most one ternary digit per reverse step. The
other congruences persist. The maximum real discrepancy
is at most $2^w q^{-0.49}<s^{-1/5}$, so all the integer
states are positive. Since $w\gg\ln s$, this proves the
assertion about the window.

## 6. Simultaneous success and the denominator

Conditional on the exposed ends, at least $s/11$ independent
switches remain for large $q$. In $C$ each contributes a
choice between two values differing by a unit modulo $M$.
For any nonzero frequency modulo $M$, a single fair choice
therefore contributes a Fourier factor of absolute value at
most $\cos(\pi/M)$. By independence and Fourier inversion
the probability of (8) is at least
$$
      \frac1M-\cos(\pi/M)^{s/11}\ge\frac1{2M}
$$
for sufficiently large $q$. Indeed $1-\cos(\pi/M)\ge2/M^2$
and $M\le q^{1/10000}$. This bound holds for **every**
setting of the exposed ends, including the dependence of the
counts on those ends.

For each fixed broad-range count pair the probability of a
reduced denominator at most $2^{s/25}$ is exponentially small.
There are $2^{\lfloor s/10\rfloor}$ equiprobable settings.
Different settings give different initial rationals, since
parity determines the subsequent word. By (9) and (2) the
minimum is $O(s^{40})$ throughout the broad range. The total
number of positive rationals that small with denominator at
most $2^{s/25}$ is $O(s^{40}2^{2s/25})$. Dividing by the
number of settings and summing over $O(q^4)$ possible counts
still gives an exponentially small bound. This union bound
uses the original independent sequences before any exposure.

The spacing failure probability from §3 is $o(q^{-1/10000})$,
also for the original sequences and all possible counts
simultaneously. Subtracting the two failure bounds from
$1/(2M)$ leaves a positive probability of success.
In fact the bound exceeds $1/(3M)$ eventually. Averaging
over the exposed ends gives a choice of ends with at least
that conditional success probability. With those ends and
counts fixed the remaining settings are equiprobable and
exponentially numerous, proving the final multiplicity claim.
This completes the theorem. $\square$

## 7. Checks and scope

A separate finite witness in the
[checker](../experiments/drop_free_excursions.py) has $s=306$,
$N=485$ and $3171<m<3172$. It was found by varying words
of five ones apiece, with seven bits on the way up and ten on
the way down, allowing a short adjustment at the summit.
Its period is stored as one hexadecimal integer. The maximum
exceeds $2^{41}m$, and 155 of the 306 odd states exceed
$2^{20}m$. The raw denominator and numerator have gcd 929,
and this prime cancels completely.

The checker traverses the actual reduced numerators and examines
all 117,370 pairs of shortened states. The largest binary and
ternary orders are 23 and 20 respectively. The least ratio
$|x-y|/(2^{v_2(x-y)}3^{v_3(x-y)})$ lies strictly between
3.77 and 3.78. This example illustrates the spacing claim.
The growing prime range and the integer window are asymptotic
claims of the separate construction proved above.

Run `python3 experiments/drop_free_excursions.py`
from the project root. The proof for arbitrarily large
periods is an existence argument, independent of sampling.

The integer window is local. These cycles need not follow an
integer trajectory beyond it. A proof seeking a contradiction
from pairwise spacing on every candidate therefore needs an
additional hypothesis to exclude this family.
