# When a block cannot appear twice on one return

[Exact checks](../experiments/cycle_block_rigidity.py) ·
[Overlapping copies](Cycle-self-overlap.md) ·
[Return conditions](Cycle-single-return.md)

A block is a nonempty list of consecutive exponents of the odd
Collatz map $2^{e_i}x_{i+1}=3x_i+1$. Its length counts odd inputs.
Its sum counts halvings. Block boundaries are odd integers.

**Theorem.** Partition one least positive integer cycle into
consecutive blocks. Suppose every block has at most $L$ odd inputs
and at least $E$ halvings, where $2^E>3^L$. Then
$$
 \boxed{\quad \max b_j-\min b_j < 2^{E-1}\quad}
$$
for the boundary states $b_j$. In particular **each block occurs
only once** in the partition. There is no upper bound on the
number of extra halvings or on the heights inside a block.

For equal counts $(L,E)$ the inequality $2^E>3^L$ is automatic
by multiplying the cycle equations. For example, a cyclic
arrangement $A,B,A,C$ of four blocks with identical counts is
impossible, even if $B$ and $C$ differ and the full word has
no smaller period. With unequal counts the hypothesis must be
checked. A repeated word at unaligned positions is a separate question.

## 1. Separation and rise

Put $U=2^E$, $V=3^L$, $A=(3/2)^{L-1}$. For a block $v$ of
length $h$ and sum $f$, let $t_i$ count the halvings before its
$i$th input, starting at $t_0=0$. Its affine equation is
$$
 2^f b'=3^h b+C_v,\qquad
 C_v=\sum_{i=0}^{h-1}3^{h-1-i}2^{t_i}.
$$
If the same block occurs at different boundaries, subtract its two
equations. The endpoints are odd and $3^h$ is odd, so the starting
values differ by a multiple of $2^{f+1}$. They are distinct by
least period. A boundary range $W$ therefore allows at most
$1+W/(2U)$ occurrences of a given block.

Call a block with $(h,f)=(L,E)$ exact. For every other block
the slope $3^h/2^f$ is less than $1/2$. Also, since
$t_i\le f-h+i$ and $t_0=0$,
$$
 C_v/2^f\le 3^{h-1}/2^f + (3/2)^{h-1}-1 < A .
$$
Consequently the quantity $(b-2A)_+=\max(b-2A,0)$ cannot rise
on these other blocks. On an exact block it can rise by at most
$C_v/U$, since $V/U<1$.

Let $S$ be the sum of $C_v$ over **all possible** exact blocks,
once each. Follow the actual cycle from its least boundary to
its greatest. The portion below $2A$ contributes at most $2A-1$
to their difference. Summing the possible rises above this level,
$$
 W\le 2A-1 + \left(1+\frac{W}{2U}\right)\frac S U .                \tag{1}
$$
This is where returning around a single integer orbit matters.
The possible words give a finite sum, and integrality limits
the number of times that sum can be used.

## 2. The total over all possible blocks

We will show
$$
                     2A-1 + S/U < U/2.                          \tag{2}
$$
An exact block amounts to a binary word of length $E$ with $L$
ones, the first in position zero and the others at the $t_i$.
Let $P_j(z)$ sum $C_v z^h$ over all binary words of length $j$
starting with one. Appending a zero leaves $C_v$ alone. Appending
a one changes it to $3C_v+2^j$. Thus
$$
 P_1=z,\qquad P_{j+1}=(1+3z)P_j+2^j z^2(1+z)^{j-1},
$$
and summing the geometric progression gives
$$
 P_E=z(1+3z)^{E-1}+
 2z^2\frac{(2+2z)^{E-1}-(1+3z)^{E-1}}{1-z}.
$$
Take the coefficient of $z^L$ and omit the subtracted series,
whose coefficients are nonnegative. Since $3^{L-1}/U<1/3$,
$$
 S/U < \tfrac13\binom{E-1}{L-1}
               +\sum_{i=0}^{L-2}\binom{E-1}{i}.
$$
The difference from $U/2$ is therefore greater than
$$
 \tfrac23\sum_{i=L-1}^{E-1}\binom{E-1}{i}
 \ \ge\ \tfrac23(L+1)2^{E-1-L}
 \ >\ \frac{L+1}{2}A .
$$
The middle inequality counts subsets containing at least $L-1$
of the first $L$ positions, possible since $E-1\ge L$.
The last uses $U>3^L$. For $L\ge3$ the final expression is at
least $2A$. For $L=1,2$ it is at least $2A-1$ directly.
This proves (2).

Inserting (2) into (1) gives $W<U/2+W/4$, hence $W<2U/3$.
This is already too small for two occurrences, which would
require $W\ge2U$. With multiplicity one, (1) sharpens to
$W\le2A-1+S/U<U/2$, as claimed.

In fact no two boundaries can share the first $E-1$ decisions
of the shortened map (one halving per decision, with $3x+1$
applied first at odd inputs). Matching those decisions would
make the difference of the starts divisible by $2^{E-1}$, by
subtracting their affine equations. That exceeds the entire range.

## 3. A test on an open piece of the orbit

On any finite path of these blocks with distinct starting states,
**every later boundary is less than $2^{E-1}$ above every earlier
one**. Choose the pair in time order with the largest positive
rise, if one exists. Every intermediate boundary lies between
those endpoints, since leaving this range would give a larger
rise. Apply (1) and (2) on that subpath. Thus successive occurrences
of the same block along such a path have strictly decreasing
starting values, spaced by at least $2^{f+1}$.

For example, take $L=3$, $E=5$. The six exact constants are
$19,23,31,29,37,49$, with $S=188$ and $2A-1+S/U=9.375$. No ascent between boundaries
can reach 16. The word $(1,1,3)$ at two different starts
would require a separation of at least 64. Here are two consecutive
occurrences on an actual path.
$$
 823\to1235\to1853\to695\to1043\to1565\to587 .
$$
The starts differ by 128. Any return from 587 to 823 would need
to escape the stated block bounds. This small example illustrates
the direction of the inequality, independently of its eventual fate.

## 4. A prime divisibility test for unequal words with equal counts

Now suppose the partition has $k\ge2$ blocks, all exact. Denote
their constants by $C_i$ and let $D=U^k-V^k$. Then
$$
 D b_i=\sum_{a=0}^{k-1}U^a V^{k-1-a} C_{i+a}
$$
with indices read cyclically. Equal constants throughout would
make all $b_i$ equal, so $g=\gcd_i |C_i-C_0|>0$. Taking differences
shows that every boundary difference is a multiple of
$$
 H=\operatorname{lcm}\left(2,\frac{g}{\gcd(g,D)}\right).
$$
The cyclic successor is a nonidentity permutation of a finite
ordered set. It must reverse some pair $b_i<b_j$,
$b_{i+1}>b_{j+1}$. Hence
$$
 \boxed{\ \max C_i-\min C_i\ \ge\ C_i-C_j
  =U(b_{i+1}-b_{j+1})+V(b_j-b_i)\ \ge\ (U+V)H.\ }            \tag{3}
$$
This uses divisibility of the actual full return. In particular,
with two blocks one has the sharper identity
$$
                  C_0-C_1=(U+V)(b_1-b_0).
$$
Thus $2(U+V)$ must divide their difference. Each odd prime power
in $U+V$ must occur in that difference, including its full
multiplicity. For instance $(1,3)$ and $(3,1)$ give $U=16,V=9$
and constants 5 and 11. They close over the rationals at
$221/175,179/175$ but the difference 6 fails the test at 5.

If the blocks share a prefix of sum $a$ and a suffix of length
$d$, leaving a variable middle of length $l$ and sum $f$, then
$C_i-C_j=2^a3^d(C_i^{\rm mid}-C_j^{\rm mid})$. The common
factor is coprime to $D$, so it divides $H$. By (3) the spread of
the middle constants alone must reach $U+V$. Yet every one is
at most $2^{f-l}(3^l-2^l)$ by $t_i\le f-l+i$. Consequently
$$
 E-f<l\log_2(3/2),\qquad l>L/\log_2 3.
$$
The second follows since $E-f\ge L-l$. Also, with $m,M$ the
extreme odd values anywhere on the cycle, each middle satisfies
$$
 C_i^{\rm mid}/2^f
 =x_{\rm end}\left(1-\prod_{\rm middle}(1+1/(3x_j))^{-1}\right)
 < lM/(3m).
$$
Thus $M/m>(3/l)2^{E-f}$. Confined differences cost height
even when none of the blocks repeats.

For $s=2L$, $N=2E$ and **all exponents in $\{1,2\}$**, there
is always a cut giving equal counts. The difference of the next
$L$ exponents' sum from $E$ changes by at most one each step
and changes sign after $L$ steps. It hits zero. For unrestricted
exponents a jump can skip zero.
## 5. Two simultaneous prime tests without a balanced cut

There is a version for **every** pair of positive blocks when
$s=2L$ and $N=2E$. Keep the two lengths equal to $L$. Rotate
by a half turn if necessary so that their sums are $E+d,E-d$
with $d\ge0$. Set $u=b_0$, $v=2^d b_1$. Then
$$
 Uv=Vu+C_0,\qquad Uu=Vv+2^d C_1.
$$
Adding and subtracting gives
$$
 \begin{aligned}
 C_0+2^d C_1&=(U-V)(u+v),\\
 C_0-2^d C_1&=(U+V)(v-u).
 \end{aligned}
$$
Thus prime powers in $U-V$ must divide the **sum**, and those
in $U+V$ must divide the **difference**. The factors are odd and
coprime. Both tests together are equivalent to integral return
for the positive rational cycle of this word. Indeed they give
integral $u+v$ and $v-u$ with the same parity, hence integral $u$.
The rotation numerators obey $2^{e_i}C^{\rm full}_{i+1}=
3 C^{\rm full}_i+D$, with $D=U^2-V^2$ coprime to six. So $D$
dividing the first full numerator implies divisibility at every
rotation. No extra power of two is lost when recovering $b_1$.

For $d>0$ the difference is odd, hence nonzero. For $d=0$ it
cannot vanish in a least period. The split therefore requires a
nonzero multiple of $U+V$ at every cut. This is an exact test,
not a proof that all candidate words fail it. The different cuts
are linked by the rotation equation and do not supply independent
divisibility trials. The split into these integer factors also
requires both period counts to be even.

~~~bash
python3 experiments/cycle_block_rigidity.py
~~~
