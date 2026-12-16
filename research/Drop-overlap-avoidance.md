# Avoiding two even distances at the same landing

[Exact checker](../experiments/drop_overlap_avoidance.py) ·
[The first-drop tree](Drop-landing-tree.md) ·
[Rational examples avoiding three](Drop-rational-cycles.md)

At each odd visit in a least positive Collatz period, start a test.
Stop at the first later value strictly below that start. The minimum
has no such drop. Two distances are even precisely when their common
destination is odd. So what would the period have to look like if
**no odd destination** received two of these drops?

**Theorem 1.** In a positive integer cycle with minimum $m\ge2^{71}$,
either two odd starts have even first-drop distances to the same
occurrence, or **all** the following bounds hold. Write $s$ for the
number of odd inputs in one least period.

| Threshold | Fraction of odd inputs strictly above it |
|---:|---:|
| $5m$ | $>99.9995\%$ |
| $8m$ | $>99.68\%$ |
| $10m$ | $>99.65\%$ |
| $16m$ | $>94.5\%$ |
| $20m$ | $>89\%$ |
| $25m$ | $>84\%$ |
| $32m$ | $>60\%$ |

There is no upper bound on $s$ or on the largest visit. More
generally, in any sequence of positive integer cycles avoiding
these pairs with $s\to\infty$, the fraction above $Rm$ tends to
one for **every fixed** $R$. The argument uses an ordered tree of
blocks in the actual orbit, with at least a factor $9/4$ in size
between successive depths.

**Theorem 2.** Suppose $m\ge64$ and no pair at a common destination
shares the prime 2 or the prime 3. Count all the halvings after each
odd multiplication $3x+1$, up to the next odd input. Then either
some count is at least five, or all counts belong to $\{1,2,4\}$
and $s$ is even. Section 4 gives the stronger nesting constraint.

**Theorem 3.** Positive rational cycles of arbitrarily large minimum
can avoid both primes simultaneously, using only $\{1,2,4\}$.
The first example of §5 has 400 odd visits and a destination shared
by 34 odd starts. Exactly one of those 34 distances is divisible by
three. The denominators are coprime to six. The construction and
the escape bounds leave open the existence of an integer cycle.

## 1. The block attached to a single odd landing

Use shortened steps $T(v)=(3v+1)/2$ for an odd input and
$T(v)=v/2$ for an even input. Write $e$ for the number of
halvings on the way from an odd input $v$ to the next odd input
$(3v+1)/2^e$. Call an odd visit a **valley** if its incoming
exponent is at least two. Such a visit is reached from an even
input. The other odd visits are reached from odd inputs and
cannot be destinations, because their incoming step increases.

Assume $m\ge64$. Cut the period at $m$, retaining it at both ends.
For each noninitial visit $v$ let $p(v)$ be the most recent earlier
value below $v$. Use the initial $m$ for $p(m)$ at the final visit.
The predecessor $p(v)$ is odd, since a halving would give another
smaller value. Its next value is at least $v$, so
$$
         v\le T(p(v))\le a\,p(v),\qquad a=(3+1/m)/2 .
$$
The minimum is a valley, since an increasing step cannot enter it.

Suppose there are no two even distances at a common destination.
By the [first-drop tree, §1](Drop-landing-tree.md), each valley
$y$ has exactly one odd child $x$, meaning that $x$ first drops
to $y$. Its only other child when even starts are included is
$2y$. The same tree argument gives
$$
 p(x)=p(y)=:u,\quad p(2y)=x,\quad
 x\le T(u),\quad 2y\le T(x),\quad y\le(a^2/2)u.               \tag{1}
$$
Indeed, scanning backwards before $y$ to $u$ the successive record
minima strictly above $y$ are exactly $2y,x$. Any other record
would be another child.

**The odd child follows $u$ immediately.** If $x$ were itself a
valley, (1) at $x$ would give $x\le(a^2/2)u$. But $x\ge2y/a
\ge 2u/a$, incompatible with $a^3<4$. Thus $x$ was reached from
an odd input. That input must be $u$, and $x=T(u)$.

Attach to $y$ the interval of odd exponents going from $u$ up
to $y$. The interval includes the step out of $u$ and ends just
before the step out of $y$. Its total gain in value is nonnegative,
strictly positive except at the root $y=m$.

* If the incoming exponent of $y$ is two, the last odd input
  already drops first at $y$. Thus it is $x$ and the block is
  exactly $(1,2)$. Call this a simple block.
* Otherwise the last exponent is $e\ge3$. The step out of $x$
  must have exponent one. An exponent at least two would make
  $x$ drop at $(3x+1)/4$, which could equal the odd $y$ only
  with exponent two. The block begins $(1,1)$ and ends with
  $e\ge3$. Call this a complex block.

## 2. Why the blocks form an ordered tree

Consider any valley $v$ strictly inside a complex block from
$u$ through $y$. It occurs after $x=T(u)$. All intermediate
states after $x$ exceed $x$ since $x$ first drops at $y$. Thus
$p(v)$ is at $x$ or later. Equality is impossible. In that
case (1) would give $v\le(a^2/2)x<2x/a\le 2y$, contradicting
$p(2y)=x$ since $v$ occurs between $x$ and $2y$.

It follows that the entire block of $v$ lies after the first
two opening exponents and before the terminal exponent of the
block of $y$. Two blocks can only be disjoint or nested, by
applying this observation at the earlier ending. Touching at
an endpoint counts as disjoint. The block of $m$ covers the whole
period and is complex since $(1,2)$ strictly increases its start.

Between the two opening exponents and the closing exponent of
any complex block, list the maximal enclosed blocks in order.
Every leftover exponent is one, since any larger exponent ends
at a valley and belongs to its own enclosed block. Give each
leftover one a place as a separate one-step child. Thus a complex
block has the form
$$
       (1,1)\ \ B_1\,B_2\,\cdots\, B_t\ \ (e),\qquad e\ge3,    \tag{2}
$$
where the children $B_i$ are simple blocks, complex blocks or
single exponents 1. Simple blocks and one-step children are leaves.

**Height property.** Each child increases its start. The first
child begins at $T^2(u)=(9u+5)/4$, and sibling starts increase
in order. Every child therefore begins above $(9/4)u$. All odd
inputs in a block are at least its starting value. In particular
the only odd inputs at or below $9m/4$ are $m$ and $T(m)$.
For this last statement, the terminal odd input of the root is
at least $(8m-1)/3>9m/4$.

To count odd inputs, assign to each node the exponents it owns
outside its children. A single 1 owns one, a simple block owns
two, and a complex block owns three. These partition the odd
inputs. For a node beginning at $u$ the second owned input, if
present, exceeds $3u/2$. The third, if present, is the terminal
odd input $(2^e y-1)/3\ge(8u-1)/3$.

## 3. Few visits near the minimum

Put $\alpha=\log_2 3$, $\gamma=\log_2(9/4)$. A node beginning
at $v$ at depth $j$, with the root at depth zero, has coordinate
$$
           r=\log_2(v/m)-j\gamma\ \ge0.
$$
Let $F_j(t)$ count the nodes at depth $j$ with $r\le t$, divided
by $s$. It is zero at negative arguments and $F_0(t)=1/s$ for
$t\ge0$. For any positive integers $P,Q$ with
$$
         P/Q>\alpha+1/(2m),\qquad \varepsilon=P-Q\alpha,
$$
the following inequality holds for $t\ge0$.
$$
 \boxed{
 F_{j+1}(t)\le F_j(t)+Q\int_0^t F_j(w)\,dw+\varepsilon .
 }                                                            \tag{3}
$$

**Proof.** Consider one child using $d$ odd inputs and $k$
shortened steps. Its base-two logarithmic gain satisfies
$$
 g=d\alpha-k+\delta\ge0,\qquad
 0<\delta=\sum_{\text{odd }v\text{ in child}}
                      \log_2(1+1/(3v))<d/(2m).
$$
Thus the integer $Pd-Qk$ exceeds $Qg$ and
$$
                   1\le Pd-Qk\le Qg+\varepsilon d.
$$
For a parent of coordinate $r\le t$, its first child has coordinate
at least $r$. The children counted below $t$ form an initial
segment. Sum the inequality over all but the last of that segment.
The gains telescope to at most $t-r$. Allow one for the last
child and sum over all parents with $r\le t$. The lengths $d$
in this sum total at most $s$, since blocks at the same depth are
disjoint. The sum of $t-r$ divided by $s$ is exactly the integral
in (3). This proves the claim.

**Limit.** Along integer cycles with $s\to\infty$ we have
$m\to\infty$, because each possible minimum determines at most
one least period. Fix $t$ and argue by induction on $j$. If
$F_j(t)\to0$, the integral is at most $tF_j(t)$, and for each
fixed $P/Q>\alpha$ we obtain $\limsup F_{j+1}(t)\le P-Q\alpha$.
Irrational rotation makes these positive errors arbitrarily
small. Hence $F_j(t)\to0$ for every fixed $j,t$. Only finitely
many depths can start at or below $Rm$, and each node owns at
most three inputs. This proves the limit in Theorem 1.

**Finite certificate.** Assume $m\ge 2^{71}$. The two fractions
$$
  \frac{103768467013}{65470613321}
  <\alpha<\frac Ns<\alpha+2^{-72}
  <\frac{10439860591}{6586818670}
$$
have cross determinant one. Here $N$ counts all shortened steps
and the middle inequalities use the full period log gain zero.
Thus $s\ge72057431991$ by adding the two denominators, as in
[the cycle count, §3](Drop-cycle-dichotomy.md).
Start with $f_0(t)=1/72057431991$ on $t\ge0$. Recursively form
polynomials
$$
       f_j(t)=f_{j-1}(t)+Q\int_0^t f_{j-1}(w)\,dw+\eta ,
$$
using the following bounds $\eta>P-Q\alpha$ and the indicated
choice of $Q$ for each next depth.

| $j$ | $P$ | $Q$ | $\eta$ |
|---:|---:|---:|---:|
| 1 | 301994 | 190537 | 0.000000094 |
| 2 | 485 | 306 | 0.001475 |
| 3 | 65 | 41 | 0.016538 |
| 4 | 8 | 5 | 0.075188 |

Extend each $f_j$ by zero at negative inputs. Put $h=0.58496$.
We have $\log_2(3/2)>h$, $\gamma>2h$ and
$(8u-1)/(3u)>2^{1.4}$ at $u\ge m$. By the counts of owned inputs
in §2 the fraction at or below $Rm$ is bounded above by
$$
    \sum_{j=0}^4\ \sum_{c\in\{0,h,1.4\}}
             f_j(\log_2 R-2hj-c),\qquad R\le32.                \tag{4}
$$
Indeed $10h>5$, so depth five is already above the threshold.
The checker uses rational upper bounds on $\log_2 R$ rounded up
to four decimal places, verified by integer powers. It evaluates
(4) using fractions, giving the table of Theorem 1.

## 4. Adding the condition at three

Suppose no pair of odd starts landing together has both distances
divisible by three. Keep the avoidance of two even distances.
In (2) write the successive child boundaries as
$$
 z_0=T^2(u),\quad z_1,\ldots,z_t=(2^e y-1)/3 .
$$
Each boundary is odd. We have $2y<z_0<4y$. The first inequality
follows from $p(2y)=x$ because $z_0$ is a later odd input before
$2y$. The second follows from $u\le y$ and $m\ge64$.
Each $z_i$ stays above its own start after leaving it until the
final chain of halvings. Thus every boundary in $(2^a y,2^{a+1}y)$
first drops to $2^a y$. Its distance is divisible by three
precisely when its residue matches that destination.

An odd step followed by $d$ halvings gives residue $(-1)^d$
modulo three. In particular $z_0$ has residue $-1$. A one-step
child ends at $-1$, a simple block at $+1$, and a complex block
at the sign of its terminal exponent, $(-1)^e$.

**An exponent 3 requires a nested odd exponent at least 5.**
For $e=3$, the final boundary is $(8y-1)/3<4y$. All boundaries
first drop to $2y$, of residue $+1$. Since $z_t/z_0<4/3$,
there is no one-step child. There must be at least two children.
In fact each block gains a factor at most $(9+5/m)/8$ by (1)
and $x=T(u)$, while
$$
 \frac{z_t}{z_0}\ge\frac{(8-1/m)/3}{(9+5/m)/4}>
                    \frac{9+5/m}{8}.
$$
At most one child can have an even closing exponent, or two
boundaries would match $2y$. Hence some child closes with an
odd exponent. If this is again three, iterate. Finiteness of
the tree gives a proper descendant closing with an odd exponent
at least five.

**Only exponents at most four.** Now every complex block closes
with four. For such a block the boundaries below $4y$ first
drop to $2y$ of residue $-1$. The first boundary $z_0$ matches it,
so no one-step child ends below $4y$. Boundaries above $4y$
first drop to $4y$ of residue $+1$, so at most one simple or
complex child ends there. At most one one-step child can end
there too, since a second rise by more than $3/2$ would exceed
$z_t=(16y-1)/3<6y$. There must be one such rise, since
$$
         z_t/(4y)\ge(16-1/m)/12>(9+5/m)/8.
$$
Thus there is **exactly one** one-step child, and it is last or
next to last. If $L$ counts simple blocks and $C$ complex blocks,
the partition into owned inputs now gives
$$
                         s=2L+4C,\qquad N=3L+7C .
$$
This proves Theorem 2.

## 5. A rational family avoiding both primes

For positive rationals of denominator coprime to six, use the
numerator for parity and multiply by the denominator's inverse
when taking residues modulo three. The following construction
works with the original additive constant 1 and actual strict
comparisons between the states.

Write $W^r$ for $r$ repetitions of an exponent word, and put
$$
 \begin{aligned}
 W_0&=(1,2),& g_0&=2\alpha-3,& b&=7-4\alpha,\\
 C(W,r)&=(1,1)\ W^r\ (1,4),&
 t_j&=\lceil b/g_j\rceil,& W_{j+1}&=C(W_j,t_j),\\
 g_{j+1}&=t_jg_j-b,& R_j&=C(W_j,t_j-1)\qquad(j\ge1).
 \end{aligned}                                               \tag{5}
$$
Here $g_j$ is the base-two logarithm of the slope of $W_j$.
The four extra exponents in $C$ contribute $-b$.
The recursive rules for $W_{j+1},g_{j+1},t_j$ start at $j=0$.
We have $0<g_{j+1}<g_j$, with equality excluded by irrationality
of $\alpha$. The gains tend to zero. Otherwise the nondecreasing
integers $t_j$ would eventually be constant, and successive positive
differences $g_j-g_{j+1}$ would then increase by that factor,
which is at least four. The return word $R_j$ has log slope
$-\delta_j$ with
$$
                0<\delta_j=b-(t_j-1)g_j<g_j\le g_1<1/50 .
$$

**Actual return.** The map of $R_j$ is affine of slope
$2^{-\delta_j}<1$ and positive intercept. Its final $(1,4)$
alone has intercept $5/32$. Hence the unique fixed point $m$
satisfies
$$
                m\ge\frac{5/32}{1-2^{-\delta_j}}>7,
                  \qquad m\longrightarrow\infty .
$$
Every prescribed odd input has odd numerator and denominator
coprime to six. Indeed, rotate the exponent list to that input
and compose the equations $2^e v'=3v+1$. With $s$ and $N$ the
counts for $R_j$, the input satisfies $(2^N-3^s)v=c$ for an
odd integer $c$, since only the first additive contribution
lacks a factor of two. Thus the indicated exponents are exact.

Every proper copy of $W_i$ increases its start since its slope
exceeds one. For $i\ge1$ its actual log gain is less than
$1/25$. Indeed the sum of the positive log corrections
$\log_2(1+1/(3v))$ around the entire return equals $\delta_j$,
and $g_i+\delta_j<1/25$. As $2^{1/25}<9/8$, each complex block,
including the root with gain zero, has output $y$ from $u$
satisfying $u\le y<9u/8$.

**The first drops.** In a simple block the second odd input
$T(u)$ drops first to the end of the block and that end exceeds
$u$. In a complex block with $r$ copies of its child, use
$z_0=T^2(u)$ and their successive endpoints $z_1,\ldots,z_r$.
The final $(1,4)$ starts at $z_r$, visits $w=T(z_r)$ and then
$8y,4y,2y,y$. We have
$$
    2y<z_0<\cdots<z_r=(32y-5)/9<4y,\quad
                  4y<w=(16y-1)/3<8y .
$$
All internal states of a block exceed its initial value by
induction, with equality at the final output only for the root.
In particular the minimum is unique, proving that the return
has least period. The first drops are now determined.

* $T(u)$ drops first to $y$ and $w$ drops first to $4y$.
* All $r+1$ boundary starts $z_0,\ldots,z_r$ drop first to
  $2y$. This is the only multiple landing introduced by this
  block. The starts within each child other than the child's
  initial input already have their drops inside that child.
* The destination $2y$ is even and has residue $-1$ modulo three.
  Exactly $z_0$ matches that residue. Each of $z_1,\ldots,z_r$
  is reached by an even exponent, giving residue $+1$.

This proves the simultaneous avoidance at all depths. For
$R_1$ we have $t_0=4$, $t_1=34$, $s=400$, $N=634$ and
$1827<m<1828$. Direct iteration gives the following table.

| Incoming odd starts | Number of destinations |
|---:|---:|
| 1 | 200 |
| 5 | 33 |
| 34 | 1 |

The counts give $200+33\cdot5+34=399$ odd first drops.
The [size obstruction](Drop-incompatibility.md#1-turning-the-simultaneous-avoidance-of-2-and-3-into-an-exclusion)
proves that this entire recursive family is nonintegral. Its
reduced denominator has logarithm asymptotic to $N$ in base two.

## Reproduction

Run the following from the project root with Python 3.10 or later.

~~~bash
python3 experiments/drop_overlap_avoidance.py
~~~

The checker uses only the standard library. Bounds on $\ln x$
come from the first 160 terms of $2\sum_{j\ge0}v^{2j+1}/(2j+1)$,
$v=(x-1)/(x+1)$, with tail at most $2v^{321}/(321(1-v^2))$
for $x\ge1$. It checks the fractional bounds, the recursion
through $t_6$, and all odd first drops of two rational cycles by
direct iteration.
