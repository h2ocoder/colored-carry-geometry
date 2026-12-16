# Avoiding both primes while passing every pairwise size test

[Exact checks](../experiments/drop_branching_excursions.py) ·
[The avoidance tree](Drop-overlap-avoidance.md) ·
[Separation of repeated blocks](Drop-incompatibility.md) ·
[Pairwise valuations](Drop-free-excursions.md)

When several odd inputs first drop to the same occurrence of $y$,
can their distances avoid sharing either 2 or 3? Yes on rational
cycles. In the [earlier family](Drop-overlap-avoidance.md#5-a-rational-family-avoiding-both-primes)
this came at a price. Long identical strings recurred at nearby
starts. An integer orbit would have had to separate those starts
by more than the whole available interval.

Here the long repetitions can be removed. The key is to choose the
shape of a whole tree first. A single rounding rule then assigns
the numbers of simple blocks so that **every** subtree has the
right sign and size of its change. Small independent choices inside
the branches supply enough variation to control all pairs at once.

**Theorem.** For infinitely many $s$ there are more than $2^{s/18}$
different least positive rational Collatz cycles with $s$ odd
inputs satisfying all the following. Use one shortened step for
$(3x+1)/2$ on odd inputs or $x/2$ on even ones. All denominators
are coprime to six, so parity and residues modulo three are defined.

1. The numbers of halvings between successive odd inputs belong to
   $\{1,2,4\}$. At every landing shared by odd first drops, **at most
   one** incoming distance is divisible by 2 and **at most one** is
   divisible by 3. There are linearly many shared landings.
2. At **every pair of distinct states**, including even ones,
   $$
       \boxed{|x-y|\ \ge\ \sqrt{s}\,
                     2^{v_2(x-y)}3^{v_3(x-y)}.}                \tag{1}
   $$
   These are the actual prime exponents of the difference. In
   particular a common future of $u$ bits and a common past with
   $v$ ones require at most $|x-y|/\sqrt{s}$ for the product
   $2^u3^v$. No repeated cyclic substring is longer than
   $128\lceil\log_2 s\rceil$ bits.
3. The minimum $m$ satisfies $m\gg s$. All but $O(\log s)$ states
   exceed $s^{500}m$. Yet the maximum is less than $s^{1300}$.
   The tree has logarithmic depth and linearly many vertices with
   two further branching directions.
4. The common reduced denominator exceeds $2^{s/36}$.

In particular the conditions at 2 and 3, the large excursions and
the pairwise size test can coexist in a single return. The rational
denominator remains an obstruction to integer closure. The theorem
makes no claim that a nontrivial positive integer cycle exists.

## 1. Fitting an arbitrary tree to a good approximation

Put $\alpha=\log_2 3$, $\beta=2\alpha-3=\log_2(9/8)$, with
$1/6<\beta<1/5$. Use an upper continued fraction convergent $n/d$
of $\beta$, of sufficiently large denominator. Put
$$
        s=2d,\qquad N=3d+n,\qquad
        0<\delta=N-s\alpha=n-d\beta<1/d .
$$
There are infinitely many such choices by irrationality.
For $1\le r<d$ every positive $c-r\beta$ with $c$ integral
is larger than $\delta$. Indeed no fraction of denominator below
$d$ lies strictly between $\beta$ and $n/d$. The preceding lower
convergent and $n/d$ have cross determinant one, so any fraction
strictly between them has denominator at least the sum of their
denominators. Thus $c/r>n/d$ and $c-r\beta>1/d$.

Words in parentheses record the exponents of two in the odd-step
equation $2^e x'=3x+1$. The simple block $A=(1,2)$ has log
slope $\beta$. A complex block has two opening exponents $(1,1)$,
some child blocks and the closing exponents $(1,4)$. Its own
four exponents contribute $4\alpha-7=2\beta-1$. We will also
move one of these four exponents in a particular bottom block,
without changing the counts.

Take **any ordered rooted tree of $n$ complex nodes** with at most
four complex children per node, at most three at the root. A
subtree of $c$ complex nodes and $l$ simple blocks has log slope
$(l+2c)\beta-c$. Require the following total numbers of simple
blocks in each subtree, including its descendants.
$$
     l(c)=\lceil c/\beta\rceil-2c\quad(c<n),\qquad
     l(n)=d-2n .                                               \tag{2}
$$
In particular the return has $2l(n)+4n=s$ odd inputs and
$3l(n)+7n=N$ shortened steps.

**There is always room.** A node whose complex children have
subtree sizes $c_i$ receives $l(c)-\sum_i l(c_i)$ direct simple
children. Write $\lambda=1/\beta-2\in(3,4)$. At a proper node
the number of direct simple children is
$$
         \lambda+\eta_c-\sum_i\eta_{c_i},\qquad
         \eta_c=\lceil\lambda c\rceil-\lambda c\in(0,1),
$$
since $c=1+\sum_i c_i$. This integer lies strictly between $-1$
and 5, even with four complex children. At the root replace
$\eta_c$ by $-\delta/\beta\in(-1,0)$. With at most three children
the same bound holds. Thus every direct count lies in
$\{0,1,2,3,4\}$, and a bottom complex node receives exactly four.

More importantly, the log slope of **each proper complex subtree**
is in $(0,\beta-\delta)$. Indeed with $r=\lfloor c/\beta\rfloor$
we have $1\le r<d$, and its log slope is
$$
           \beta-(c-r\beta),\qquad c-r\beta>\delta .           \tag{3}
$$
This simultaneous margin will absorb the full additive correction
on the orbit. The root has log slope $-\delta$.

## 2. Actual first drops and a choice at a bottom node

Allow either of the following two bottom blocks at each occurrence.
The central formula displays exponents. The last column displays
shortened bits, with 1 at odd inputs.

| Name | Exponent word | Shortened bits |
|:---:|:---|:---|
| $V_0$ | $(1,1) A^4 (1,4)$ | $11\,(110)^3\,1101\,1000$ |
| $V_1$ | $(1,1) A^3 (1)\,A\,(4)$ | $11\,(110)^3\,1110\,1000$ |

The full return has slope $2^{-\delta}$ and positive affine
intercept. Its fixed point $m$ is positive. The root ends with
$(1,4)$, contributing intercept $5/32$, so
$$
                  m\ge\frac{5/32}{1-2^{-\delta}}\gg d.         \tag{4}
$$
In particular take $m>7$. At each designated odd input $x$ the
rotated odd-step equation gives $(2^N-3^s)x=C_x$ with $C_x$ odd,
since only the first additive term lacks a factor of two. All
the parity decisions follow, and the denominator is coprime to
six. Every shortened step preserves that reduced denominator.

The actual log gain on any arc equals its log slope plus
$$
             \sum_{x\text{ odd on arc}}\log_2(1+1/(3x)).
$$
The sum of these positive corrections over the period is $\delta$
by the return equation. Thus (3) shows that every proper complex
block from $u$ to $y$ satisfies $u<y<9u/8$. At the root $y=u$.
Simple blocks strictly increase their start.

For clarity, here are all the first drops. In a simple block,
the second odd input first drops at the final value $(9u+5)/8$.
Consider next a complex block with its usual closing $(1,4)$.
Start at $z_0=(9u+5)/4$ just after its opening $(1,1)$ and list
the successive child endpoints $z_1,\ldots,z_t$. Then
$$
       2y<z_0<\cdots<z_t=(32y-5)/9<4y .
$$
The last pair of odd steps takes $z_t$ through
$w=(16y-1)/3$, then $8y,4y,2y,y$. By induction each child's
intermediate states exceed its start. Thus all $z_i$ first
drop to $2y$, while $w$ drops first to $4y$ and the second
opening input $(3u+1)/2$ first drops to $y$.

At the alternative bottom block $V_1$, the three simple children
first take $z_0$ to $z_3$. The next exponent 1 brings us to $w$,
then the last simple block to $v$, and the last exponent 4 to $y$.
The relevant inequalities are
$$
 \begin{aligned}
  2y&<z_0<z_1<z_2<z_3=(256y-73)/81<4y,\\
  4y&<w=(128y-23)/27<v=(16y-1)/3<8y .
 \end{aligned}                                                \tag{5}
$$
The four starts $z_0,\ldots,z_3$ first drop to $2y$, and
$w,v$ first drop to $4y$. Again the second opening input first
drops to $y$. These lists, together with the drops inside each
child except from its initial input, exhaust the odd starts
other than $u$. All intermediate states exceed $u$. This proves
the induction and makes $m$ the unique minimum, hence the
period is least.

All shared destinations just listed are even. The residue after
an exponent $e$ is $(-1)^e$ modulo three. At $2y$ only $z_0$
matches its residue $-1$, since all completed child blocks end at
residue $+1$. In (5) only $v$ matches the residue $+1$ of $4y$.
This proves simultaneous avoidance under **every** choice of the
bottom blocks.

## 3. A branching shape with independent choices throughout

Put $L=\lceil\log_2 s\rceil$, $T=512L$, $n=3M+r$ with
$0\le r\le2$. For large enough $s$, $M>T+1$. Form a tree of
$M$ core nodes, starting with a chain of $T$ nodes and continuing
with a complete binary tree on the remaining $M-T$ nodes, filling
the last level from the left. Add a bottom complex child on each
side of the core children at **every** core node. Add one more
bottom child at each of $r$ distinct nonroot chain nodes.
This gives exactly $n$ complex nodes and the required degree
bounds. There are $\asymp s$ nodes with two core children.

At a core node place the direct simple blocks from (2) just after
the first bottom child, with the extra bottom child, if any, next.
In shortened bits the node begins with 11 and ends with 11000.
Each of the
$$
              H=2M+r\ge2n/3>\beta s/3>s/18
$$
bottom children independently takes either form from §2. The bits
affected by each choice form a four-bit switch $1101$ versus
$1110$. Switch locations are fixed. Consecutive switch starts
are at most 40 bits apart, even across the seam. Indeed between
successive 19-bit bottom blocks one can have at most four simple
blocks and an opening, or a closing and an opening. Every core
node has a bottom child at each end.

If a core node starts at $u$, every core child starts above
$(9/4)u$ and below $4y<(9/2)u$ by §2. There are at most
$7+4\cdot3+3\cdot19=76$ bits per core node outside its own
core children. All the corresponding states lie between $u$
and $100u$. For instance the bottom blocks start below $(9/2)u$.
Even in (5), the simple block ending at $v$ has intermediate
halving input $2v< (32/3)y$, which is less than twelve times
the bottom block's own start. The other intermediate values
obey the same bound. Consequently

* all states outside the subtree of the core node at depth $T$
  number $O(L)$, and inside it all states exceed $s^{500}m$,
* the states outside the subtree beginning at depth $100L$
  are at most $100m5^{100L}$,
* the maximum state of the period is at most $100m5^{514L}$.

Here the root has depth zero, and the depth of the complete
binary part is at most $L$. The
[elementary minimum estimate](Drop-elementary-period.md)
gives $m<s^{20}$, since its argument needs only the return
product and the integer counts. Hence the last two upper bounds
are below $s^{300}$ and $s^{1300}$ respectively for large $s$.

## 4. Bounding both prime orders, simultaneously for all pairs

Use independent fair choices of $V_0,V_1$. This is the
[two-arc calculation](Drop-free-excursions.md#3-controlling-actual-powers-of-two-and-three)
with the switches now placed along the tree. For two prescribed
different times and $10\le h\le128L$, either prime $p=2,3$ satisfies
$$
                    \Pr(v_p(x-y)\ge h)\ll 2^{-h/40}.           \tag{6}
$$

To verify it, orient the arc from $x$ to $y$ to contain at least
half the shortened bits. Expose any switches cut by the endpoints.
Suppose the complementary arc has $k$ bits with $a$ ones, so
$k\ge1$. A whole switch on the long arc has $i$ preceding bits
and $j$ subsequent ones on that arc, fixed under all remaining
choices. Its flip changes $x-y$ by
$$
             \pm\frac{4\cdot2^i3^j(2^k-3^a)}{2^N-3^s}.
$$
Indeed the numerator offsets for $1101$ and $1110$ differ by
four. Compose the two affine maps in the two orders to get the
display. For $p=2$ this change has order $i+2$. For $p=3$
and $a>0$ it has order $j$. If $a=0$ then $k\le3$ and
$v_3(x-y)=v_3(2^k-1)<10$, since all states are units at three.

For the binary test use the first $h$ bits of the long arc,
and for the ternary test the last $h$. There are at least
$h/40-O(1)$ whole switches with distinct orders below $h$ in
the respective test. Keep every other choice fixed. At most one
setting can pass the divisibility test, since two different
settings differ by a sum with a unique term of smallest order
below $h$. This proves (6).

A union bound over $O(s^2)$ pairs with $h=128L$, and a second
over the $O(L^2)$ pairs outside the depth-$T$ subtree with
$h=\lfloor L/10\rfloor$, show that with probability tending to
one **both** orders are below their respective thresholds. In
particular no two different positions have $128L$ common future
bits. Equal future bits force the binary power by subtraction,
and a common past forces the ternary power by the affine formula.

## 5. Real separation and the denominator

We use the [elementary two-sided inequality](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
$|j\alpha-k|\gg j^{-40}$ for positive integers $j$ and integral
$k$. A nonempty arc with no ones has absolute log slope at least
one. Assume the simultaneous valuation bounds of §4.

**Both states at most $s^{450}$.** These positions are outside
the depth-$T$ subtree and can be joined across the seam or along
one side without entering it. The arc uses $O(L)$ bits. Its log
correction is at most $\delta<2/s$. Its absolute log slope is
$\gg L^{-40}$. By (4) this yields
$$
                 |x-y|\gg sL^{-40}.
$$
The two prime powers together are at most $6^{L/10}=O(s^{0.3})$,
so (1) holds for large $s$.

**Some state above $s^{450}$.** The two powers are at most
$6^{128L}<s^{340}$ eventually. If the smaller state is below
$s^{420}$ the difference suffices immediately. Otherwise both
states are inside the subtree beginning at depth $100L$, by §3.
Join them in its linear order. The entire arc stays above
$(9/4)^{100L}m>s^{100}$, including any descents between branches.
Its log correction is $O(s^{-99})$ while its absolute log slope
is $\gg s^{-40}$. Thus $|x-y|\gg s^{380}$, proving (1) also in
this case.

Finally distinct settings of the $H$ switches give distinct
cycles. The unique minimum fixes the rotation and the parity
decisions are deterministic. Every state of a cycle has the same
reduced denominator. There are at most $O(s^{20}2^{s/18})$
positive rationals under $s^{20}$ of denominator at most
$2^{s/36}$, by summing over denominators. This is $o(2^H)$
since $H>\beta s/3$ and $\beta>1/6$. The simultaneous tests
succeeded for a proportion tending to one, leaving more than
$2^{s/18}$ cycles as claimed.

## 6. Exact checks and scope

Run from the project root using Python 3.10 or later.

~~~bash
python3 experiments/drop_branching_excursions.py
~~~

At $(n,d)=(26,153)$ the checker uses a shorter chain of three
nodes to test the construction directly. In five examples it
follows all 485 shortened steps and computes all 305 odd first
drops. For example one choice gives the following counts.

| Number of odd starts at a landing | 1 | 2 | 4 | 5 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Number of landings | 141 | 12 | 12 | 6 | 4 | 2 | 2 |

It also checks the exact change in the two-arc expression when
each switch is flipped, and builds the full tree and parity word
at $s=381074$ with $N=603988$ and 21585 switches. These finite
checks test the combinatorics and the arithmetic identities.
The all-pairs inequality and denominator bound are asymptotic
existence results. We do not assert them for the small examples.
