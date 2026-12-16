# Which different landings can share a prime?

[Integer checks](../experiments/drop_nested_compatibility.py) ·
[Several starts, one landing](Drop-common-landing.md) ·
[Successive drops](Drop-shared-gaps.md) ·
[Boundary residues](Drop-prime-ambiguity.md)

Run a single Collatz first drop. For every odd state along the way,
draw an arrow to the **first** later state strictly below it.
Group arrows by the occurrence where they end. At a landing with
two or more arrows, let $G$ be the gcd of their distances.

Three facts hold.

* For a **fixed** parity word, a finite prime-by-prime test decides
  exactly which lists of gcd values occur on infinitely many lifts.
  It also gives their frequency.
* For every prime $p\ge5$, a single word can have $p$ strictly nested
  landings such that **exactly one** of their gcds is divisible by $p$.
  Every choice of which one occurs. Even testing every sublist of
  size $p-1$ can miss an incompatibility.
* If we may **choose** the word, any finite nesting of marked
  landings can realize arbitrary positive gcds simultaneously.
  Each pair of distances at a marked landing can have the specified
  gcd. We can assign additional prime powers to individual distances.

The first two facts concern constraints within a given word.
The third shows why a proposed universal obstruction needs some
additional hypothesis about that word.

## 1. A conflict at 7 inside one first drop

Use a 1 for $(3x+1)/2$ and a 0 for $x/2$. Write $x_i$ for the
state after $i$ bits, starting at $x_0$. For the word
$1111111000010$ the initial values are $2431+8192t$, $t\ge0$.
At $t=0$ the states are

$$
\begin{aligned}
2431&\to3647\to5471\to8207\to12311\to18467\to27701\\
&\to41552\to20776\to10388\to5194\to2597\to3896\to1948.
\end{aligned}
$$

There are two distinct landings of interest.

| Landing | Odd start indices | Distances in order | Gcd |
|---|---|---|---|
| $x_{10}$ | $2,3$ | $277+936t$, $3013+10152t$ | $\gcd(7,t-2)$ |
| $x_{13}$ | $0,11$ | $483+1631t$, $649+2187t$ | $\gcd(2198,t-59)$ |

The inner landing requires $t\equiv2\pmod7$ for both distances
to be divisible by 7. The outer one requires $t\equiv3\pmod7$.
Both requirements occur infinitely often, and they can never occur
together. In fact the two gcds are always coprime. The first drop
from $x_0$ takes 21 ordinary operations. The arrows ending at
$x_{10}$ lie inside that drop. We never restart the process at
$x_{13}$ to produce the second test.

Two consecutive lifts show the change of prime divisibility.

| Start | Inner landing | Inner gaps | Outer landing | Outer gaps |
|---:|---:|---|---:|---|
| 18,815 | 40,186 | 2,149 and 23,317 (gcd 7) | 15,070 | 3,745 and 5,023 (gcd 1) |
| 27,007 | 57,682 | 3,085 and 33,469 (gcd 1) | 21,631 | 5,376 and 7,210 (gcd 14) |

![The inner and outer arrow pairs and their distinct required residues](drop-nested-conflict.png)

[Reproduce the diagram](../experiments/drop_nested_figure.py) ·
[What a return word must satisfy](Drop-return-cost.md#several-landings-in-one-return)

The same phenomenon at 23 occurs with $110111111110001000$ and
$x_0=118555+262144t$, $t\ge0$.

| Landing | Odd start indices | Distances in order | Gcd |
|---|---|---|---|
| $x_{17}$ | $4,5$ | $39831+88074t$, $139863+309258t$ | $3\gcd(23,t-4)$ |
| $x_{18}$ | $0,3$ | $38439+84997t$, $53259+117765t$ | $\gcd(86388,t-22137)$ |

Here $23\mid86388$ and $22137\not\equiv4\pmod{23}$.
The [checker](../experiments/drop_nested_compatibility.py) verifies
the complete arrow structure at the least start and on the slopes,
then checks every lift in a full joint gcd period for each table.

## 2. All gcds on the same lift

Fix any word of $N$ bits, and let $s_i$ count the ones in its
first $i$ bits. The parity class has a least positive start $X$,
since the two possible lifts at each step give opposite next bits.
On $x_0=X+2^Nt$ we have
$$
             x_i=X_i+B_it,\qquad B_i=2^{N-i}3^{s_i}.
$$
The slopes are distinct by unique factorization. All comparisons
among these finitely many states therefore agree with the slope
comparisons for sufficiently large $t$. This determines the arrow
groups on a tail. A finite initial part can be checked directly.
The unshortened multiplication step introduces only an even input
and increases each positive odd state.

Fix a landing $j$ with at least two odd starts $i$. Use all of
them, or any chosen subset of at least two. Set
$$
 a_i=X_i-X_j,\qquad b_i=B_i-B_j,\qquad d=\gcd_i b_i.
$$
Choose Bézout coefficients $\sum_i\lambda_i b_i=d$, and put
$$
 c=\sum_i\lambda_i a_i,\qquad
 H=\frac1d\gcd_{i<l}|b_i a_l-b_l a_i|.
$$

**Single landing law.** The gcd of the indicated gaps equals
$$
  G_j(t)=\gcd(H,c+dt)=J_j\gcd(R_j,t-\tau_j).                 \tag{1}
$$
Here $J_j=\gcd(H,c,d)$, and $R_j$ is the largest divisor of
$H/J_j$ coprime to $d/J_j$. Solve
$(d/J_j)\tau_j\equiv-c/J_j\pmod{R_j}$. At $R_j=1$ take $\tau_j=0$.

**Proof.** Each $b_i>0$. For two incoming starts $i<l$, the
map from $i$ to $l$ is expanding because $l$ comes before the
first drop from $i$. The map from $l$ to $j$ contracts. Both
intercepts are positive, since both starts are odd. If the two
gap lines vanished at the same rational $t$, those two maps would
have the same fixed point. Their fixed points have opposite
signs. Thus every displayed determinant is nonzero.

Put $h_i=b_i/d$. The numbers $a_i-h_i c$ generate the same
integer ideal as the minors $h_i a_l-h_l a_i$. Indeed the
differences are combinations of the minors using the $\lambda_l$,
and substitution recovers the minors from the differences.
Subtracting $h_i(c+dt)$ from each gap proves the first equality,
since $c+dt$ itself is a combination of the gaps. After removing
$J_j$, a prime dividing both $H/J_j$ and $d/J_j$ cannot divide
$c/J_j$. Every remaining prime power in $H/J_j$ sees an invertible
slope. This gives the second equality. $\square$

**Joint test.** Prescribe exact values $G_j=J_j f_j$ at a finite
list of landings. First require $f_j\mid R_j$. For each prime $p$
dividing some $R_j$, write
$$
 e_j=v_p(f_j),\qquad r_j=v_p(R_j),\qquad E=\max_j e_j.
$$
Choose $\tau_*$ from any index attaining $E$. Use $v_p(0)=\infty$.

1. Require $v_p(\tau_*-\tau_j)\ge e_j$ at every index. Require
   equality whenever $e_j<E$ and $e_j<r_j$.
2. Among the indices with $e_j=E<r_j$, count the **distinct**
   residues $\tau_j\bmod p^{E+1}$. Call the count $c_p$.
   Require $c_p<p$.

These conditions are necessary and sufficient for infinitely many
lifts. When they hold, their natural density among the lifts is
$$
                        \boxed{\prod_p \frac{p-c_p}{p^{E+1}}},     \tag{2}
$$
where $E$ in each factor is that prime's maximum. If any test
fails, no lift on the stable tail works.

Indeed $t\equiv\tau_*\pmod{p^E}$ is forced. This already decides
all tests of smaller depth and all capped tests by step 1.
The uncapped tests at depth $E$ each forbid exactly one of
the $p$ next digits. Step 2 counts their union. The Chinese
remainder theorem gives (2), including the empty product.
For divisibility alone there are no forbidden digits. In that
case the ordinary pairwise congruence checks always suffice.

**How many conditions can a conflict require?** A failure at a given
prime $p$ always has a witness involving at most $p$ landings.
A failed individual divisor test needs only one. A failure in
step 1 uses the maximizing index and the index that fails.
For a failure in step 2, retain one index for each of the $p$
forbidden digits. They still force the same prefix and exclude
every continuation. Section 3 attains this bound at every $p\ge5$.

The primes 2 and 3 behave differently for the question of whether
$p$ divides $G_j$ at all. On one fixed word each of these tests
can vary at **at most one** landing. Indeed, for an odd start $i$,
$$
 b_i=2^{N-j}3^{s_i}\big(2^{j-i}-3^{s_j-s_i}\big).
$$
Since $s_j>s_i$, the last factor is coprime to six. Variation
modulo 2 requires the final landing $j=N$. Variation modulo 3
requires the group containing the first odd input. This argument
only concerns divisibility by the first power of the prime.

## 3. When every proper sublist works

**Theorem.** For every prime $p\ge5$ there is a single outer
first-drop word with $p$ strictly nested marked landings. Exactly
two odd starts send arrows to each marked landing. On every
sufficiently large lift exactly one of the $p$ gcds is divisible
by $p$. The index of that landing is uniform over a period of
$p$ lifts. There is a list of **exact integer gcds** at the
marked landings for which every proper sublist occurs infinitely
often but the complete list never occurs on the stable tail.

### Building a rising and a falling block

Let $\alpha=\log_2 3$. The height of a word of $d$ ones in $n$
bits is $d\alpha-n$, the logarithm to base two of its affine
slope. Let $T=10$, of height $-\delta$ with
$\delta=2-\alpha$. Its affine formula is $T(z)=(3z+1)/4$.
Choose two words $A,C$ with the following properties.

* $A$ has height $a$ with $\delta<a<\alpha-1$. Every nonempty
  proper prefix has height greater than $a$.
* $C$ has height $-c$ with $0<c<1$. Every nonempty proper
  prefix has positive height. Set $B=CT$ and
  $\epsilon=c+\delta-a$, choosing $0<p\epsilon<\delta$.
* Modulo $p$, the affine formulas of $A,B$ are respectively
  $z\mapsto z+1$ and $z\mapsto z-1$.

Here and below formulas are composed in orbit order. To construct
$A$, choose its counts $d,n$ both multiples of $p-1$. To
construct $C$, choose $d+1,n+2$ both multiples of $p-1$.
The desired open height intervals admit arbitrarily large counts
in these residue classes. Indeed with $d=d_0+(p-1)k$,
$n=n_0+(p-1)l$, the heights divided by $p-1$ differ from
$k\alpha-l$ by a fixed constant. Irrational rotation gives the
claim. Choose $A$ first, then choose $c$ just above $a-\delta$.
Both $d$ and $n-d$ can be as large as needed.

For either word begin with a 1, then $p-1$ four-bit choices
$1101$ or $1110$, then all remaining ones followed by all
remaining zeros. Each choice has positive partial heights,
so the initial part stays at least $\alpha-1$ high. In the
final descent the last proper prefix is one unit above the
endpoint. This proves both prefix requirements. The counts
give slopes 1 modulo $p$ for $A$ and $B$ by Fermat's theorem.
Each switch changes its offset numerator by 4 up to sign.
Subsequent affine slopes are units, so each switch adds an
independent nonzero increment to the final offset modulo $p$,
even with $T$ appended. Each such choice enlarges any nonempty
proper set of attainable residues by at least one, since a
nonzero increment generates the additive group. These choices
therefore give the required translations.

### Strict nesting and the one forced prime

Use the word $A^p B^p$. Let $u_i$ denote the state after
$i$ copies of $A$, for $0\le i\le p$. Put $y_p=u_p$.
In descending index order, $B$ sends $y_{i+1}$ through $C$
to $z_i$ and then through $T$ to $y_i$. Measured from $u_0$,
the heights are
$$
 H(u_i)=ia,\qquad H(y_i)=ia-(p-i)\epsilon,\qquad
 H(z_i)=H(y_i)+\delta .
$$
For $0\le i<p$ this gives
$$
 H(y_i)<H(u_i)<H(z_i)<H(y_{i+1})\le H(u_{i+1}).
$$
For $i>0$ also $H(u_{i-1})<H(y_i)$. All proper interior states
of $A$ lie higher than its end, and those of $C$ lie higher
than its beginning. Consequently every state strictly between
$u_i$ and $z_i$ is higher than $z_i$. The last bit pair $T$
has only one odd start. Thus $u_i$ and $z_i$ first drop to
$y_i$, while every intervening odd start drops no later than
$z_i$. For $i>0$, any start before $u_{i-1}$ that lies above $y_i$
already drops by $u_{i-1}$, and those inside the preceding
$A$ already descend by $u_i$. This proves the claimed arrow
groups, including the first drop from $u_0$ to $y_0$.

Modulo $p$ the inward and outward translations cancel, so
$$
                 y_i\equiv u_i\equiv u_0+i\pmod p.
$$
Exactly one condition remains for $p$ to divide the gcd at
$y_i$, namely $z_i\equiv y_i$. Since $4y_i=3z_i+1$ and
$p\ge5$, this holds precisely when $y_i\equiv1\pmod p$.
Exactly one $i$ works. A full lift changes $u_0$ by a power
of two, so all indices occur equally often.

Finally, in (1) each of these groups has $p\nmid J_j$ and
$p\mid R_j$ since divisibility varies. Fix a common reference
lift and for each group request the prime-to-$p$ part of its
gcd there as its **entire** gcd. Keep the reference lift
modulo all the prime-to-$p$ parts of the $R_j$. Choose its
residue modulo $p$ to put the one mandatory factor on any
omitted index. The Chinese remainder theorem realizes every
proper sublist, and the full list is impossible. $\square$

The checker constructs strictly nested examples at 5 and 7.
There is also a shorter illustration at 5 with disjoint inner
segments in one outer drop. Write $W=1111101000$ and use
$1^5 W^5 0$. Each copy sends $287+1024t$ to $205+729t$,
adding 3 modulo 5. Its landing at local bit 9 receives starts
1 and 2 with gcd $3\gcd(5,t-3)$. Thus the gcd is 15 precisely
at entry residue 4 modulo 5 and otherwise 3. The five entries
run through every residue. Any four gcds can be 3, but never
all five.

## 4. What can be prescribed when the word is free?

Take a finite rooted ordered tree. Each vertex $v$ represents a
marked landing with $K_v\ge2$ odd starts. The interval of $v$
runs from its earliest start to its landing. Put each child interval
strictly between any two consecutive marked starts of the parent,
or between its last marked start and its landing. Siblings occupy
disjoint intervals in the prescribed order.

**Realization theorem.** Choose any positive integer $M_v$ for
each vertex. There is one finite word, realized by infinitely
many initial integers, in which the marked intervals have precisely
this arrangement. The root interval is a single first drop.
Exactly $K_v$ odd starts inside the root segment first drop to
each marked landing $y_v$. At each vertex their distances
$g_{v,i}=x_{v,i}-y_v$ satisfy
$$
                 \gcd(g_{v,i},g_{v,l})=M_v\qquad(i\ne l).
$$
Additional unmarked landings are allowed. The marked starts
at each vertex can be equally spaced in orbit time, with ordinary
first-drop lengths as large as desired.

For any finite set of primes one can also prescribe nonnegative
integers $e_{v,i,p}=v_p(g_{v,i}/M_v)$ subject to two conditions.

* At a fixed vertex and prime, at most one exponent is positive.
* If $v_2(M_v)<2$, all the extra exponents at 2 are zero.

Both are necessary when the incoming drops have ordinary lengths
at least six. The first follows from the pairwise gcds. For the
second, every such odd start is $3\bmod4$, since an odd start
greater than one beginning with 10 already drops in three ordinary
operations. Thus if even one gap is nonzero modulo four all
gaps at that landing have the same valuation at 2.
There is no restriction linking the choices at different vertices.
For example, prescribed odd primes may form one prime-index chain
distributed over several landings.

### Proof. The finite set of primes to control

Let $L=\sum_v K_v$. Include in $S$ all prescribed primes, all
primes up to $L$, the primes dividing $6\prod_v M_v$, and
all prime divisors of $2^r-1$ for $1\le r<\max_v K_v$.
Set unspecified extra exponents to zero. Write
$$
 f_{v,i,p}=v_p(M_v)+e_{v,i,p},\qquad
 D=\prod_{p\in S}p^{1+\max_{v,i} f_{v,i,p}}=2^u3^w B,
 \qquad \gcd(B,6)=1 .
$$
At each vertex prescribe the following state information.

1. Modulo $3^w$, set $x_{v,0}\equiv2$ at the first start.
   With $f=f_{v,0,3}$, choose $y_v\equiv1$ if $f=0$ and
   $y_v\equiv2+3^f$ otherwise. For $i>0$ choose
   $x_{v,i}\equiv y_v\pm3^{f_{v,i,3}}$, choosing the sign so the
   result is a unit. All these residues are units.
2. For each $p\mid B$, modulo the full power of $p$ in $B$,
   let $y_v\equiv0$ and $x_{v,i}\equiv p^{f_{v,i,p}}$.
3. Prescribe $u$ forward parity bits at each marked state.
   When $m=v_2(M_v)\ge2$, use all ones at $y_v$.
   At $x_{v,i}$ use $f_{v,i,2}$ ones, a zero, then ones
   to reach $u$ bits. When $m<2$, use all ones at the
   starts and $m$ ones, a zero and then ones at the landing.
   Use this latter rule also when $m=2$ and every extra
   exponent at 2 is zero.

The first two rules give the exact requested valuations at odd
primes in $S$. The third uses the fact that two states have
difference of valuation $b$ at 2 precisely when their first
$b$ parity bits agree and the next one differs. Every prescribed
start prefix has all partial heights at least
$2\alpha-3=\log_2(9/8)>0$.

### Two ways to join prescribed states

An incoming tail of $8w$ bits with $w$ ones can supply any
prescribed unit modulo $3^w$, independently of the state before
the tail. Every nonempty suffix has height at most $-1$.
For completeness, working backwards from a unit $r\bmod3^j$,
use a 1 followed by $d-1$ zeros with $3\le d\le8$.
For $j>1$ choose $2^dr\equiv4$ or $7\pmod9$ and replace $r$
by $(2^dr-1)/3\bmod3^{j-1}$. The six choices run through
all units modulo nine. At $j=1$ require $2^dr\equiv1\pmod3$.
After $w$ choices pad with leading zeros to reach $8w$ bits.
Each full piece has height $\alpha-d<-1$ and every nonempty
proper suffix of a piece consists of zeros. This proves the claim.

In each connecting segment insert $B-1$ switches as in §3,
with none needed at $B=1$. The offset increments are units
modulo $B$, including after intervening fixed bits. A unit
generates the additive group also for composite $B$, giving
any desired transmission from the incoming to the outgoing
residue modulo $B$. Choices on separate segments are independent.
These are the two elementary constructions from
[the boundary theorem](Drop-prime-ambiguity.md).

### Fitting the child intervals inside a parent

Build upwards, starting at the leaves. At a vertex with $K$
starts use $K$ blocks, and append a final zero to the last
block. Block $i$ has $m_i d$ ones in $m_i n$ bits. If $K\ge3$
use $m_i=1$ for all $i$. For $K=2$ use 1 and 2 in either
order, choosing the longer block at a start whose prescribed
prefix does not begin with 110. Such a start always exists
by rule 3. Put $k=\sum_i m_i=\max(3,K)$ and choose
$$
 h=d\alpha-n,\qquad
 \frac{\delta}{k}<h<\min(1/k,2\alpha-3),\qquad \delta=2-\alpha.
$$
This interval is nonempty since $3(2\alpha-3)>\delta$, or
$3^7>2^{11}$. Both $d$ and $n-d$ can be arbitrarily large
by irrational rotation. We will make all nonempty proper
prefixes of block $i$ higher than $m_i h$ before appending the
last zero. The total height $kh-1$ of the completed word lies
strictly between $-(\alpha-1)$ and zero. This last condition
will separate this vertex from its parent.

Begin with the prescribed binary start prefix. Its partial
heights exceed $m_i h$ even in the longer block, since there
the only possible zero follows at least three ones, and
$\min(\alpha-1,3\alpha-4)>2(2\alpha-3)$.
For each child assigned to this block, in order, insert

* a run of $q$ ones, then $B-1$ switches and a ternary tail
  supplying the residue $1\bmod3^w$,
* one further 1, then the completed child word including
  its final zero,
* the child's prescribed $u$ bits at its landing.

Use a fixed $q$ with $q(\alpha-1)>8w+1+u$. The switches have
positive partial heights, the incoming tail can lose at most
$8w$, the child loses less than one unit and stays positive
relative to its start until its last bit, and the landing
prefix can lose at most $u$. Thus every insertion stays strictly
above $m_i h$ and ends higher than it began. The single 1
immediately before the child sends the ternary residue 1
to 2 as required. More importantly, the state just before that
1 lies **below the child's landing**, since the child loses
less height than $\alpha-1$. Any earlier start high enough
to reach that landing must already have dropped by this
preceding state. This excludes every outside arrow.

After the children insert another $B-1$ switches, then all
remaining ones and zeros in that order, reserving space at
the end for a ternary tail to the next marked start. For the
last block use a tail to twice the designated landing residue,
since the appended zero will halve it. The reserved prefix,
children, switches and tail have fixed counts before we
choose $d,n$, so the two filler counts can be made nonnegative.
The final tail has strictly negative height on each nonempty
suffix, so all proper prefixes reaching the tail lie above
$m_i h$. The sorted filler rises and falls between two heights
above $m_i h$. This proves the prefix requirement.

Each connecting segment now has its own switches for the
residues modulo $B$. Starting from the marked start, transmit
to the first child start, then from each child landing to the
next start, and finally to the next parent start or landing.
Include the final halving when applicable. Every prescribed
binary prefix and ternary output is unaffected by these
choices. At the root the initial residue modulo $3^w B$ and
the final one modulo $2^u$ are supplied by lifting the full
word, since the initial slope is a power of two and the final
slope a power of three. This fixes one lift class modulo $D$.

At block boundaries the heights rise from zero to $kh<1$,
then fall below zero on the last bit. Every block start first
drops to the common landing. Every interior position lies
strictly higher than its own block end and so cannot send an
arrow to the final landing. The input before the final zero is
even. Together with the separation of each child proved above
this gives the required exact counts throughout the tree.
Sibling intervals are disjoint and every child lies strictly
inside its assigned block. For $K\ge3$ equal counts give equal
ordinary time spacing, and for $K=2$ there is only one spacing.
All comparisons apply to actual states on sufficiently large
lifts by the affine slope argument in §2.

### Eliminating all unintended shared factors

At the primes in $S$ the desired pairwise gcds now hold by
construction. Let $p\notin S$. Only finitely many such primes
can divide two distances at one vertex, since each must divide
a nonzero determinant from §2. At a vertex put $U=2^n$,
$V=3^d$. For a start with $r$ units of width left, meaning
$r=\sum_{l\ge i}m_l$, the affine slope to the landing is
$(V/U)^r/2$. The full lift slope at the start is a unit
modulo $p$, so the gap slope vanishes modulo $p$ precisely
when
$$
                           (V/U)^r\equiv2\pmod p .
$$
Two distinct such indices would give $2^{|r-r'|}\equiv1\pmod p$.
Here $|r-r'|\le K-1$ when $K\ge3$ and is at most two when
$K=2$. The first possibility was excluded in $S$ and the
second gives at most the prime 3. Hence at most one gap
slope vanishes per vertex.

Avoid the roots of all remaining gap lines modulo $p$,
across all vertices. This excludes at most $L<p$ residues.
Then at each vertex at most one distance is divisible by
$p$. Combine these choices for the finite set of determinant
primes with the previous lift class modulo $D$ by the Chinese
remainder theorem. Infinitely many sufficiently large starts
remain. This proves the realization theorem. $\square$

## 5. Scope and checks

Run `python3 experiments/drop_nested_compatibility.py` from
the project root. It checks the joint test against direct counts,
including the two full periods in §1, and constructs both the
strictly nested and disjoint examples in §3. For §4 it verifies
a 2,359-bit first drop with two sibling intervals of gcds 12
and 10 inside a parent of gcd 4. Its 2,416-bit example puts
a child of gcd 12 between the third marked start and the landing
of a parent whose three gaps are pairwise coprime. Both tests
check the individual orders at 2, 3 and 5 and every arrow to
each marked landing.

The unbounded statements above
are proved mathematically. The results concern finite segments.
They impose no closing equation on a lift and do not exclude
a nontrivial cycle.
