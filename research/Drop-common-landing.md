# Prescribing the exact gcd of first drops to one destination

[Integer checks](../experiments/drop_common_landing.py) ·
[Which endings can coexist?](Drop-suffix-decoder.md) ·
[Restrictions in a cycle](Drop-cycle-dichotomy.md) ·
[Successive drops](Drop-shared-gaps.md)

Consider one stretch of a Collatz orbit. Draw a line from each
odd input to the **first** later value strictly below it.
Several lines can end at the very same occurrence of a value.

![Three first drops to 361 from 379, 427 and 481](drop-common-landing.png)

The first drop from 379 has length 13. Inside it, the first
drops from 427 and 481 have lengths 8 and 3. They all end at
361. The distances are 18, 66 and 120, with gcd 6. For these
specific lengths the prime factors are quite restricted.
If we are free to choose the lengths, the following holds.

**Theorem.** Fix an integer $K\ge2$ and **any** positive integer
$M$. There are infinitely many positive starting integers $X$
with this property. Stop at the first value $y<X$. Inside this
segment, including $X$, there are **exactly** $K$ odd inputs
$x_0=X,x_1,\ldots,x_{K-1}$ whose own first strict drops end at
that occurrence of $y$. They satisfy
$$
 x_0<x_1<\cdots<x_{K-1},\qquad
 \boxed{\gcd(x_0-y,\ldots,x_{K-1}-y)=M.}
$$
The starts can be equally spaced in orbit time. One fixed finite
parity word works for infinitely many choices of $X$.

The theorem holds for every fixed odd $a\ge3$ under either rule
$ax+1$ or $ax-1$ on odd inputs, with halving on even inputs.
It includes $3x+1$, $3x-1$, $5x+1$ and $7x+1$. The count is
restricted to **odd starts inside the indicated segment**.
For instance, the last even input $2y$ also falls to $y$.
No statistical assumption about any orbit is used.

**Stronger result for prime multipliers (§5).** Every pair of
these distances can have gcd exactly $M$. After division by $M$,
each distance can carry its own specified odd prime to a prescribed
power. The primes can form any finite prime-index chain.

## 1. An example with the primes 11 and 23

The factor $506=2\cdot11\cdot23$ occurs in the
[earlier length-19 calculation](Drop-shared-gaps.md). Here we
prescribe it as the **exact** gcd of three overlapping drops.
Use one bit for each halving, with a 1 when a multiplication
and addition immediately preceded it. Read the following blocks
from left to right.
$$
 P=11011101010,\qquad Q=11111100010,\qquad
 \text{full word}=P\,P\,Q\,0 .
$$
There are seven ones in each eleven-bit block. Starting at the
first row gives one actual trajectory. Each subsequent row starts
18 ordinary operations later on it.

| Start | Operations to the shared end | Gap from $4{,}176{,}292{,}121{,}285$ | Gap divided by 506 |
|---:|---:|---:|---:|
| 6,859,056,374,619 | 55 | 2,682,764,253,334 | 5,301,905,639 |
| 7,324,588,032,859 | 37 | 3,148,295,911,574 | 6,221,928,679 |
| 7,821,715,833,919 | 19 | 3,645,423,712,634 | 7,204,394,689 |

The entries in the right column are pairwise coprime.
Direct iteration checks all 34 shortened steps and tests every
odd position for an earlier drop. In particular the common endpoint
does not require a return to a previously visited state.

## 2. The word construction and its cuts

Use a shortened 1 step $(ax+\epsilon)/2$ with
$\epsilon\in\{1,-1\}$ and a 0 step $x/2$. Write
$\alpha=\log_2 a$, $A=\alpha-1$. The height of a bit string
with $d$ ones in $n$ bits is $d\alpha-n$, the base-two logarithm
of its affine slope. Every nonempty string has nonzero height
by unique factorization. Every finite word occurs at exactly one
residue class modulo $2^j$ for a word of $j$ bits. Indeed
the two lifts of a $j$-bit class to the next modulus give current
values differing by an odd number, hence opposite next bits.

Choose a large integer $d$ with
$$
 n=\lfloor d\alpha\rfloor,\qquad h=d\alpha-n,\qquad
                          0<h<1/K .                              \tag{1}
$$
Such $d$ are arbitrarily large by irrational rotation. Take two
words $P,Q$, each with $d$ ones in $n$ bits, with the property

> Every nonempty proper prefix of either word has height strictly
> greater than $h$.

We give their explicit construction in §4. Form the word
$$
                         P^{K-1}\, Q\, 0 .                        \tag{2}
$$
The exponent denotes repetition. At the successive block ends
the heights are $h,2h,\ldots,Kh$, all in $(0,1)$. The final 0
makes the height negative. Each block start therefore has all
its proper nonempty prefix slopes greater than one and its
complete slope below one, measuring up to the shared endpoint.

At any interior position of a block the height is **above** the
height at that block's end. The intervening steps contract, so
that position must fall below its starting value by the end of
its block, strictly before the common destination. This excludes
every extra odd start. The position just before the final bit
is even.

These slope comparisons are comparisons of actual states on
every sufficiently large lift. Each intervening map is affine
with a fixed intercept. All states increase without bound along
the progression of lifts, and there are finitely many comparisons.
This argument handles the minus sign too. The intermediate
unshortened multiplication step increases every sufficiently large
odd value and introduces only an even input. Thus the same first
drops occur in ordinary time. Each of the first $K-1$ blocks uses
$n+d$ ordinary operations.

## 3. The gcd on a fixed word

Put $U=2^n$, $V=a^d$, $E=V-U>0$, $D=2U-V>0$. Write the maps
of $P$ and $Q0$ as
$$
 x\longmapsto\frac{Vx+C}{U},\qquad
 x\longmapsto\frac{Vx+F}{2U}.
$$
The offsets $C,F$ have sign $\epsilon$. Appending 0 doubles
the denominator without changing the numerator. If the one
positions of an $n$-bit block are $b_0<\cdots<b_{d-1}$ indexed
from zero, its offset is
$$
                    \epsilon\sum_{j=0}^{d-1}2^{b_j}a^{d-1-j}.     \tag{3}
$$

**Exact law.** Let $X=X_0+2U^K t$ run through the parity class
of (2), beginning sufficiently far out for the slope comparisons.
Then for some $t_0$,
$$
 H=|DC+EF|>0,\qquad
 \boxed{\gcd_{0\le i<K}(x_i-y)=\gcd(H,t-t_0).}                  \tag{4}
$$
Every divisor of $H$ occurs as the exact gcd infinitely often.
For fixed $P,Q$, the same bound $H$ works for any $K$ satisfying
(1), although the starting progression and $t_0$ can change.

**Proof.** Write $\delta_i=x_{i+1}-x_i$ for $0\le i<K-1$.
Since the first $K-1$ blocks all use $P$, we have
$U\delta_{i+1}=V\delta_i$ whenever both differences exist.
Coprimality gives a positive integer $z$ with
$$
              \delta_i=U^{K-2-i}V^i z .
$$
For $K=2$ this says simply $z=\delta_0$. The gcd of the
differences is $z$. Write $g=x_{K-1}-y$. Subtracting consecutive
gaps shows that their joint gcd equals $\gcd(z,g)$.

The last instance of $P$ and the final $Q0$ give
$$
 V^{K-1}z=E x_{K-1}+C,\qquad 2Ug=D x_{K-1}-F .
$$
Eliminating $x_{K-1}$ yields
$$
                  V^{K-1}D z-2UE g=DC+EF .                     \tag{5}
$$
The right side is nonzero by the common sign. Increasing $t$ by
one increases $x_{K-1}$ by $2UV^{K-1}$, so it increases $z,g$
by $b=2UE$ and $c=V^{K-1}D$ respectively. These increments are
coprime. Indeed $D$ is odd, $U,V$ are coprime and
$\gcd(E,D)=\gcd(V-U,U)=1$.

Choose integers $r,l$ with $rb+lc=1$. The pair
$(rz+lg,cz-bg)$ is obtained from $(z,g)$ by an integer matrix
of determinant $-1$, so it has the same gcd. The first coordinate
increases by one per lift, and the second is the constant in (5).
This proves (4), with $t_0$ the negative of the first coordinate
at $t=0$. For any $M\mid H$ take $t\equiv t_0+M\bmod H$.
This realizes exactly $M$, even when $M=1$ or $M=H$. $\square$

## 4. Making an arbitrary integer divide the bound

It remains to choose $P,Q$ making $M\mid DC+EF$ while preserving
all strict prefix inequalities. Write
$$
               M=2^u m_a B,\qquad \gcd(B,2a)=1,
$$
where $m_a$ contains just the prime powers supported on primes
dividing $a$. Take $v\ge1$ with $m_a\mid a^v$ and
$e=\lfloor Av\rfloor+1$. Put $u'=\max(1,u)$ and $b=B-1$.

Choose $d$ as in (1) sufficiently large that
$$
 L=d-u'-3b-v\ge0,\qquad j=n-d-b-e-1\ge0,\qquad n\ge u .
$$
We write $S$ and $S'$ for two independent lists of $b$ four-bit
blocks, each entry chosen from $1101$ and $1110$. Set
$$
 \begin{aligned}
 P&=1^{u'}\, S\,1^L\,0^j\,1^v\,0^{e+1},\\
 Q&=1^{u'}\, S'\,1^L\,0^{j+1}\,1^v\,0^e .
 \end{aligned}                                                   \tag{6}
$$
Both words have the required counts. The choices never impair
the prefix test. The opening ones reach height at least
$A>1/2>h$, and every nonempty prefix of either four-bit option
has positive height. In the last run $1^v0^e$ or $1^v0^{e+1}$
every nonempty terminal segment has negative height, since
$e>Av$. Thus every proper prefix reaching that run ends above
$h$. In the intervening run of ones followed by zeros the height
first rises and then falls between two heights above $h$.

Now apply three independent divisibility tests.

* **At two.** The first $u$ bits agree, so $C\equiv F\bmod 2^u$
  by (3). Since $2^u\mid U$, we have
  $DC+EF\equiv V(F-C)\equiv0\bmod 2^u$.
* **At every prime of the multiplier.** All terms of (3) before
  the final $v$ ones vanish modulo $m_a$. Those last ones in $Q$
  have been shifted one bit to the right, giving $F\equiv2C\bmod m_a$.
  As $m_a\mid V$, this gives $DC+EF\equiv U(2C-F)\equiv0\bmod m_a$.
* **At every remaining prime.** A change from 1101 to 1110 changes
  its own numerator offset by $-4\epsilon$. Its contribution to
  the full offset changes by this number times a power of two and
  a power of $a$ by (3). This is a unit modulo $B$ when $B>1$.
  The switches add independently, since positions and counts are
  fixed. Starting with one attainable residue, each new switch
  enlarges the attainable set by at least one until it fills the
  group. Otherwise a nonempty proper set would be invariant under
  translation by a generator. Thus $B-1$ switches suffice. Choose
  $S$ to give $C\equiv0\bmod B$ and $S'$ to give $F\equiv0\bmod B$.
  For $B=1$ there is nothing to choose.

The three factors are coprime, so $M\mid H$. Equation (4) now
gives infinitely many starts with that exact gcd. This finishes
the theorem. For $a=3$ the [shorter switch bound](Drop-prime-ambiguity.md)
can reduce $B-1$ to $O(\log^2(2B))$ when constructing large examples.

## 5. Prescribing a prime-index chain, even with pairwise gcd fixed

For a prime multiplier we can choose the prime powers carried by
the individual distances as well. This construction allows the
first $K-1$ blocks to differ, keeping the same counts and lengths.

**Theorem.** Suppose $a$ is an odd prime. Fix $K\ge2$, $M\ge1$
and a finite set of odd primes $p$. For each $p$ prescribe
nonnegative integers $e_{i,p}$ for $0\le i<K$, at most one
of them positive. Infinitely many segments as in the first
theorem satisfy, with $g_i=x_i-y$,
$$
 \boxed{\gcd(g_i,g_j)=M\ (i\ne j),\qquad
          v_p(g_i/M)=e_{i,p}\ \text{for every prescribed }i,p.}
$$
The restriction to at most one positive entry per prime is necessary
for pairwise gcd $M$. In particular, starting with any odd prime,
iterate the map taking $p$ to the $p$th prime. Any finite initial
chain can be assigned in order to the normalized distances, with
any positive exponents. One may also permute those assignments.

**Example.** Keep the very same 34-bit word from §1 and change
its input by $1{,}307{,}152\cdot506\cdot2^{34}$. It now ends at
$6{,}918{,}679{,}610{,}956{,}421$. The following three normalized
gaps are pairwise coprime. Each selected prime occurs to exactly
the indicated exponent, in only its own row.

| Odd start | Gap divided by 506 | Selected prime power |
|---:|---:|---:|
| 11,363,097,243,039,982,427 | 8,783,434,055,501,751 | $17^2$ |
| 12,134,323,081,312,715,611 | 10,307,595,791,218,615 | $59$ |
| 12,957,892,860,757,279,807 | 11,935,204,050,990,481 | $277$ |

The 17th prime is 59 and the 59th is 277. The selected powers
were prescribed by choosing the lift. The first example in §1
has the same entire input parity word but different factors.
Thus even this much binary data leaves the chain undetermined.

### Proof, part I. Fix the local divisibilities

Let $\mathcal S$ contain all prescribed primes, all primes up
to $K$, the primes dividing $2aM$, and every prime divisor of
$\prod_{r=1}^{K-1}(2^r-1)$. Set unspecified $e_{i,p}$ to zero,
also at 2. Put
$$
 T=\prod_{p\in\mathcal S}p^{1+\max_i e_{i,p}},
 \qquad MT=2^u a^v B,\qquad \gcd(B,2a)=1 .
$$
Use $K$ stripped blocks, each with $d$ ones and $n$ bits satisfying
(1), with the final 0 restored only on the last one. We want
$v_p(g_i)=v_p(M)+e_{i,p}$ for all $p\in\mathcal S$.
Here are independent choices ensuring this.

**At the multiplier.** Put $e=\lfloor Av\rfloor+1$.
End the last stripped block with $(01)^v0^e$. Its restored word
therefore ends with $(01)^v0^{e+1}$. Put $\beta_i=v_a(M)+e_{i,a}$ for $0\le i<K$. For each earlier
block ending at $x_i$ ($1\le i<K$), use the latter tail with one
change. Exchange 01 for 10
in the pair with exactly $\beta_i$ pairs after it. We have
$0\le\beta_i<v$. Viewed modulo $a^v$, each terminal output
is independent of the input to the tail, since the slope
numerator contains $a^v$. Relative to the tail producing $y$,
the exchange moves just one 1 by one position. By (3) the
difference of the outputs is $a^{\beta_i}$ times a unit
modulo $a^v$, as required. The residue of $y$ is already
determined. Prescribe $x_0\equiv y+a^{\beta_0}\bmod a^v$.

**At the other odd primes.** Prescribe $y\equiv0\bmod B$ and
$x_i\equiv M\prod_{p\mid B}p^{e_{i,p}}\bmod B$ for all $i$.
Within each block choose the switches of §4 independently
to send the desired input residue to its desired output. This
works for either block length, since the denominator is a unit
modulo $B$. If $B=1$ this part is vacuous.

**At two and at the level of actual words.** Begin every block
with $u$ ones. This forces every $x_i$ to equal
$\rho=-\epsilon/(a-2)\bmod 2^u$, the fixed residue of the all-ones
path, by the affine congruence. Require $y\equiv\rho-M\bmod2^u$.
For the blocks to fit, take $d$ in (1) sufficiently large to hold
the opening ones, $B-1$ switches and the specified tail. Put all
remaining ones followed by all remaining zeros between the switches
and the tail, separately in each stripped block. This is possible
since $d$ and $n-d$ both grow without bound. Every nonempty suffix
of each **stripped** tail has negative height, since a suffix
containing a one has at least $e$ zeros and at most $v$ ones.
Thus the strict prefix proof in §4 is unchanged. In particular
there are exactly $K$ indicated odd starts.

A full parity lift adds $2U^K$ to $x_0$ and $V^K$ to $y$.
The first increment is a unit modulo $a^v B$, the second a unit
modulo $2^u$. The Chinese remainder theorem therefore supplies
the conditions on $x_0$ at odd primes and on $y$ at two together.
All intermediate constraints follow by the block construction.
Take a sufficiently large such lift as the reference segment.

### Proof, part II. Exclude every other common prime

Increase the initial integer by $M\cdot2U^K t$. Number gaps here
by the number $j=1,\ldots,K$ of blocks left at that start, so
$j=K-i$. The normalized gaps have the form
$$
 L_j(t)=b_j+c_jt,\qquad
 c_j=V^{K-j}(2U^j-V^j).
$$
Indeed the increment of the start per unit $t$ is
$2M U^j V^{K-j}$ and that of the destination is $M V^K$.
Keeping $t\equiv0\bmod T$ preserves all prescribed valuations.

No two lines have a common rational zero. Such a zero would
give equal values at two block starts and at the final destination
in the affine formulas. The map between the two starts is expanding
and has intercept of sign $\epsilon$. The map from the later one
to the end is contracting by (1) and has intercept of the same
sign. Their fixed points have opposite signs. Consequently all
determinants $b_jc_l-b_lc_j$ for $j\ne l$ are nonzero.

Only the finitely many primes dividing these determinants can
divide two normalized gaps. For any such $p\notin\mathcal S$,
at most one slope vanishes modulo $p$. Otherwise
$(V/U)^j=(V/U)^l=2\bmod p$ for two different indices, forcing
$2^{|j-l|}=1\bmod p$, contrary to the choice of $\mathcal S$.
Avoid the at most $K$ roots from the nonconstant lines modulo
$p$. This leaves at least one residue since $p>K$. At most
one line can then be zero there. Combine these choices with
$t\equiv0\bmod T$ by the Chinese remainder theorem. Infinitely
many positive $t$ remain, and every pair of normalized gaps is
coprime. This proves the theorem. $\square$

**Why distinguish composite multipliers?** At $a=15$, for
$K\ge3$ and $M=5$, the pairwise assertion is impossible.
Each internal odd start and the final landing occur after a
multiplication followed by some positive number $r$ of halvings,
so their residues modulo 15 are $\epsilon\,2^{-r}$. Equality
modulo 5 forces equal $r\bmod4$ and hence equality modulo 3.
Thus two internal gaps divisible by 5 would share 3 as well.
The first theorem still gives an exact **joint** gcd of 5,
since the initial start has no incoming residue restriction.

## 6. What this establishes about possible cycles

A large common factor, even with many starts sharing a destination
at regularly spaced times, is compatible with a true finite orbit.
The construction uses freedom in the initial integer. A returning
orbit would have to satisfy its closure equation too. In particular,
the 506 example does not exhibit a cycle.

In the other direction a [cycle counting argument](Drop-cycle-dichotomy.md)
forces a choice between high visits and pairs of overlapping drops
with a shared factor of three in the ranges proved there. The
[ending counts and sampling theorem](Drop-suffix-decoder.md) address
a separate question about recovering earlier entries in the length
list. No random sampling assumption is needed here.

Run the exact examples and construction tests with Python 3.10 or
later. The optional figure uses Matplotlib.

~~~bash
python3 experiments/drop_common_landing.py
python3 experiments/drop_suffix_decoder.py --plot research/drop-common-landing.png
~~~
