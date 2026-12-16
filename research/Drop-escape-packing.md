# Counting the exponent words inside a tree of single odd landings

[Exact checks](../experiments/drop_escape_packing.py) ·
[The ordered tree](Drop-overlap-avoidance.md) ·
[Period and height obstructions](Drop-incompatibility.md)

Suppose a positive integer Collatz cycle with minimum $m\ge2^{71}$
has **no odd destination shared by two odd first drops**.
Write $s$ for its least odd period, $N$ for the total number of
halvings and $2^{e_i}x_{i+1}=3x_i+1$ for the odd steps.
Put
$$
   G=\sum_i(e_i-3)_+,\qquad H_R=\#\{i:x_i>Rm\}.
$$
Thus an exponent five contributes two to $G$. All logarithms
below are base two.

**Theorem.** For any $R\ge1$, let
$$
 k=\lceil\log_3(Rm)\rceil,\qquad
 D=\lfloor\log_{9/4}R\rfloor .
$$
Then
$$
 \boxed{\quad
   \left(1-\frac{2H_R}{s}\right)\log s
        < k h+D\log b+4 .
 \quad}                                                        \tag{1}
$$
Use any row whose assumptions hold.

| Additional assumption | $h$ | $b$ |
|---|---:|---:|
| None | $0.667+21G/s$ | 2 |
| All $e_i\le3$ | $0.661$ | 2 |
| All $e_i\le4$ and no two first-drop distances to one occurrence are both divisible by three | $0.549$ | 5 |

This is a restriction involving the size of **integer** visits.
The idea is to count how many different exponent windows the
tree can generate. The number of enclosing blocks at a low
start bounds how much information about the earlier tree is
needed to read the window.

**A growing height threshold.** For example, assume
$s\ge2^{256}$ and $m\le4115s^2$. Then at least one of
$$
             G>s/1000,\qquad H_{s^{1/20}}>s/100                \tag{2}
$$
holds. Thus if the cycle rarely spends extra halvings beyond
the third, more than one in a hundred odd visits exceed
$m\,s^{1/20}$. With all $e_i\le3$ the threshold improves to
$m\,s^{2/25}$. Under the third row of the table it improves to
$m\,s^{1/10}$. The [continued fraction bound](Cycle-product-band.md)
supplies $m\le4115s^2$ through $s\le2^{16384}$. The finite
inequality (1) needs neither bound on $s$ nor a comparison
of $m$ with $s^2$.

The [earlier ordering estimates](Drop-overlap-avoidance.md#3-few-visits-near-the-minimum)
can give stronger frequencies at small fixed multiples of $m$.
Here the multiplier itself can be a power of the period.
Section 5 also gives a frequency bound for exponents at least four.
A large $G$ can come from many moderately long divisions or
from a few very long ones. The proof does not rule out either
possibility or exclude an unbounded range of excursions.

## 1. How the tree uses the odd inputs

We use the [ordered decomposition](Drop-overlap-avoidance.md#2-why-the-blocks-form-an-ordered-tree)
obtained by cutting at $m$. Each node represents one of three
ordered lists of exponents.

| Node | Exponents | Number of nodes |
|---|---|---:|
| A single rise | $(1)$ | $A$ |
| A simple block | $(1,2)$ | $L$ |
| A complex block | $(1,1)$, its children in order, then $e\ge3$ | $C$ |

The root is complex. Every child increases its own start.
A simple or complex node starting at $u$ ends at
$y\in[u,(9u+5)/8]$. Its odd inputs are all at least $u$,
and a child begins above $(9/4)u$. Give a complex node direct
ownership of its two opening exponents and its closing exponent,
and a leaf all of its exponents. A position owned by a node of
depth $d$ has odd input at least $(9/4)^d m$.

A complex node has at least two children. In fact, if it closes
with $e$, the child list has overall ratio
$$
      \frac{(2^e y-1)/3}{(9u+5)/4} .
$$
For $e=3$ this lies strictly between $1.17$ and $1.34$.
One single rise would multiply by more than $3/2$, so none
occurs there. A simple or complex child multiplies by less
than $1.126$, forcing at least two children. For $e\ge4$ the
ratio exceeds 2 and every individual child multiplies by less
than 1.51. There can be at most $2(e-3)$ single rises. Indeed
the ratio is less than $2^e/5$ by $y\le(9u+5)/8$, and
$(3/2)^{2(e-3)+1}>2^e/5$ at $e=4$ and hence thereafter.
Thus $A\le2G$.

Set $U=A+L+C$ and $v=2N/s-3$. The exact counts give
$$
 \begin{aligned}
 s&=A+2L+3C,\qquad N=A+3L+5C+G,\\
 C&=vs+A-2G,\qquad U=(1-v)s/2+G .
 \end{aligned}                                                 \tag{3}
$$
The period product gives $\alpha<N/s<\alpha+1/(2m)$,
where $\alpha=\log 3$.

## 2. A description of any window, including its unfinished blocks

Generate the exponent list in tree order. Each branch used
to describe the list has a probability and a cost equal to
minus the logarithm of that probability. These auxiliary
probabilities count descriptions and impose no probability
law on the cycle. A stack saves the action due when the
current child finishes. On returning from the root, restart
at the beginning of the tree.

The following instructions emit one exponent on each step.
If a choice leads directly to another action without emitting
an exponent, execute that action on the same step.

1. Begin a node. Choose its type and emit 1. A single rise
   finishes immediately. A simple node needs a final 2, and
   a complex node needs its second opening 1.
2. Emit the final 2 of a simple node and finish.
3. Emit the second opening 1. Begin the mandatory first
   child next, saving action 4 for when it finishes.
4. Choose by a fair bit whether the next child will be last.
   Begin it immediately, saving action 5 if last and action 4
   otherwise.
5. Choose and emit the closing exponent $e\ge3$ and finish.

Finishing restores the saved action, or restarts at action 1
when the stack is empty. The stack has one entry per ancestor,
and each entry is action 4 or 5. At $x_i\le Rm$ there are
at most
$$
                   5\sum_{d=0}^D 2^d\le 10\cdot2^D
$$
possible initial states of this generator. This bound includes
windows beginning midway through an opening or closing.

Use probabilities $1/128,127/256,127/256$ for the three node
types in table order, and
$(127/128)(1/128)^{e-3}$ for a closing exponent. Action 4 is
used $U-1-C$ times because there are $U-1$ children and each
complex node has one mandatory first child. With
$\tau=\log(128/127)$, the total cost in a period is
$$
 \begin{aligned}
 &7A+(1+\tau)(U-A)+(U-1-C)+\tau C+7G\\
 &\qquad=(2+\tau)U+(6-\tau)A+(\tau-1)C+7G-1\\
 &\qquad\le
 \left((2+\tau)(1-v)/2+(\tau-1)v\right)s+(21-\tau)G-1
 <0.667s+21G .
 \end{aligned}                                                 \tag{4}
$$
Here (3) makes the coefficient of $A$ exactly five before
using $A\le2G$. If all exponents are at most three, no single
rise occurs and every closing exponent is known. Use a fair
bit for the two node types. The total cost becomes
$2U-C-1=(1-2v)s-1<0.661s$.

## 3. Further compression when avoiding three as well

Assume the third row of (1). By the
[boundary residue test](Drop-overlap-avoidance.md#4-adding-the-condition-at-three),
every complex node closes with four and has exactly one single
rise, last or next to last among its children. Remove these
single rises temporarily and call all remaining children ordinary.

There are at least four ordinary children at each complex
node. For the child ratio in §1 at $e=4$ use $y\ge u$.
It exceeds $2.36$, while one rise and at most three ordinary
children would give a ratio below $1.51(1.126)^3<2.36$.
Writing $c=C/s$ we now have
$$
 A=C,\quad s=2L+4C,\quad N=3L+7C,\qquad c=N/s-3/2 .
$$

Choose a simple node with probability $4/5$, a complex node
with probability $1/5$. Keep the first three actions of §2
with these choices. The remaining five actions, which also
give the possible stack entries, are as follows.

* Begin the mandatory second ordinary child.
* Begin the mandatory third ordinary child.
* Begin an ordinary child of index at least four. Choose
  whether this child is last by a fair bit. If last, choose
  by a second fair bit whether the removed single 1 goes
  immediately before or immediately after this child.
* Emit the single 1 after the last ordinary child.
* Emit the closing 4 and finish.

Specifically, each of the first three ordinary children returns
to the instruction for its successor. A nonfinal child of
index at least four returns to that same choice of finality.
For a last child with a preceding 1, emit that 1 on the choice
step and start the child next, saving the closing 4 for its
return. For a last child with a following 1, start the child
immediately, saving the action that emits 1 followed by the
closing action. Thus an initial state at $x_i\le Rm$ has at
most $8\sum_{d=0}^D 5^d\le10\cdot5^D$ possibilities.

There are $L+C-1$ ordinary children. The cost per odd input
is bounded above by
$$
  (1/2-2c)\log(5/4)+c\log 5
       +(1/2-c)-3c+c<0.549.                                   \tag{5}
$$
The last three terms count choices of finality, then one
choice of placement per complex node.

## 4. Why small integer visits require distinct descriptions

Take all windows of $k$ odd steps with both initial and final
odd inputs at most $Rm$. Let $p$ be their number divided by $s$,
so $p\ge1-2H_R/s$. These windows all have **different exponent
words**. Subtracting two copies of the same affine equation
with exponent sum $E$ gives
$$
   2^E(x_{i+k}-x_{j+k})=3^k(x_i-x_j).
$$
Their distinct odd endpoints would differ by a nonzero multiple
of $2\cdot3^k$, impossible below $Rm$. This is where integrality
is used. Equivalently, the corresponding shortened binary
words, one 1 followed by $e_i-1$ zeros for each exponent, are
all distinct.

Give each possible initial state equal probability, then run
the indicated generator until $k$ exponents have been emitted.
The actual window descriptions have total probability at most
one, since they lead to different words. Their total cost is
therefore at least $ps\log(ps)$ by the arithmetic-geometric
mean inequality, interpreted as zero when $p=0$. Each initial
state costs at most $\log 10+D\log b$. The remaining charges
over the windows are at most $khs$ since each exponent position
occurs $k$ times among all cyclic windows, with nonnegative
charges. Thus
$$
             p\log(ps)\le p(\log 10+D\log b)+k h .
$$
Now $-p\log p\le1/(e\ln2)<0.54$ and $\log 10+0.54<4$,
which proves (1).

For the stated examples write $R=s^\delta$. Then
$$
 D\le\frac{\delta\log s}{\log(9/4)},\qquad
 k\le1+\frac{\log 4115+(2+\delta)\log s}{\log 3}.
$$
At $\log s\ge256$ the checker verifies that the right side
of (1) is below $0.98\log s$ for each row below. This proves
(2) and its two variants.

| $h$ | $b$ | $\delta$ |
|---:|---:|---:|
| $0.688$ | 2 | $1/20$ |
| $0.661$ | 2 | $2/25$ |
| $0.549$ | 5 | $1/10$ |

## 5. Counting long divisions without weighting the exponent

A few very large exponents can contribute substantially to $G$.
A different description gives a bound on their **number**
$$
                       X=\#\{i:e_i\ge4\}.
$$
Assume only the original avoidance of shared odd landings.
With $k,D$ as in (1),
$$
 \boxed{\quad
   \left(1-\frac{2H_R}{s}\right)\log s
       < k(0.746+24X/s)+D\log 7+5 .
 \quad}                                                        \tag{6}
$$
For example if $s\ge2^{1024}$ and $m\le4115s^2$, then
$$
           X>s/1000 \qquad\text{or}\qquad H_{s^{1/200}}>s/1000 .
$$
At the same period sizes we also have
$X>s/2000$ or $H_{s^{1/100}}>s/1000$.

### Assigning probabilities to whole child lists

Split complex nodes into those closing with three and those
closing with at least four. Give the four types the weights
$$
 \lambda=1.675,\qquad
 a=\lambda^{-1},\quad l=\lambda^{-2},\quad c=0.039,\quad x=0.004 ,
$$
respectively for a single rise, simple block, complex node
closing with three, and complex node closing with at least four.

A node closing with three cannot contain a single rise as a
direct child, by §1. It can have **at most two simple children**,
since $(9/8)^3>1.34$. Allow every list with these two
restrictions and at least two children. At a node closing with
at least four allow every list with at least two children.
Give each list probability proportional to the product of
its child weights. With $r=l+c+x$ and $t=a+r<1$, the two
normalizing sums are
$$
 Z_3=\sum_{j=0}^2\frac{l^j}{(1-c-x)^{j+1}}-1-r,\qquad
 Z_4=\frac{t^2}{1-t}.
$$
Indeed $j$ simple children leave $j+1$ slots for sequences
of complex children. Subtract the lists of length zero and one.
The checker verifies $Z_3/c<\lambda^3$ and
$Z_4/x<2^{14}\lambda^3$.

Choose the root type among the two complex types with equal
probabilities. At the actual closing of a node of the fourth
type assign $e\ge4$ probability
$(1/1024)(1023/1024)^{e-4}$. This choice can be deferred until
the closing because the allowed child lists do not depend on
the precise exponent.

In the product of the probabilities, every nonroot node
contributes its weight once as a child. The probability $1/2$
at the root exceeds either possible root weight. Divide the
complex weights by their respective normalizing sums. Before
the precise exponent choices the total probability is therefore
at least $\lambda^{-s}2^{-14X}$, using the one, two and three
owned exponents of each type. There are at most $N-s<0.585s$
additional units of exponent above four. The cost in bits
over one period is bounded by
$$
 s\log\lambda+14X+10X+0.585s\log(1024/1023)<0.746s+24X .
$$

### Reading these descriptions from a cut

The child-list probabilities can be generated one child at
a time. At a node closing with three, remember how many more
children are compulsory, initially two, and how many more simple
children are allowed, initially two. Decrease the first counter
to a minimum of zero, and decrease the second on each simple
child. At a node closing with at least four only the first
counter is needed. At each decision the mass for a possible
child equals its weight times the sum of the weights of all
permitted continuations with the updated counters. A stop is
given mass one when allowed. Normalize these masses at each
step. All sums converge since $t<1$, and successive normalizers
cancel to give exactly the stated probability for a whole list.

When beginning a child, save its parent's updated counters.
For a parent closing with three, after one child the counters
are $(1,1)$ or $(1,2)$. After two or more the possibilities
are $(0,0),(0,1),(0,2)$. For the other parent one saves
either 1 or 0. Hence each saved entry has just seven possible
values. Before the first child there are two additional list
states, one for each parent type. Besides these nine list states
there are four actions for a root start, the final 2 of a simple
node, and the second opening 1 of either complex type.
A list decision emits its child's first exponent or the
parent's closing exponent on the decision step itself.
This gives at most $13\sum_{d=0}^D7^d<16\cdot7^D$ initial
states at a low input. Apply §4 with these states and this
cost to obtain (6), since $\log 16+0.54<5$.

Run the checks with Python 3.10 or later and assertions enabled.

~~~bash
python3 experiments/drop_escape_packing.py
~~~
