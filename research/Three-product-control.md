# Simultaneous first drops of factors and products

[Prime classes](Prime-classes.md) · [Paired-bit proof](Paired-powers.md) · [Exact arithmetic checks](../experiments/three_product_control.py)

Use the shortened Collatz step $T(n)=n/2$ at even inputs and
$T(n)=(3n+1)/2$ at odd inputs. Write $\tau(n)$ for the first
positive time the orbit is below $n$, allowing infinity.
For a block $2^K\le a_i<2^{K+1}$ of **independently chosen**
exponents, say that several starts survive together if all their
first drops are after step $K$. This refers to a finite deadline.

A simple obstruction is that $x,y,xy$ for integers $x,y>1$ cannot
all survive step two. Each would have to be $3\bmod4$. Two
changes to the problem yield complete classifications below.

## 1. Individual factors and the entire product

Let $k\ge3$, $x_i=p_i^{a_i}$ with bases $p_i>1$, and look at
the $k+1$ starts

$$
x_1,\ldots,x_k,\qquad w=x_1\cdots x_k .
$$

Every $p_i$ must be $3\bmod4$, all exponents must be odd, and $k$
must be odd. Otherwise at least one start drops by step two.
Under these conditions put $d_i=v_2(p_i+1)$ and

$$
R(2)=27,\quad R(3)=7,\quad R(4)=15,\quad R(d)=31\ \ (d\ge5).
$$

**Theorem.** The exact test for arbitrarily long joint delays is

$$
\boxed{\prod_i R(d_i) \bmod32\ \in\ \{7,15,27,31\}.}
$$

If the test fails one of the starts drops by step five for every
choice of exponents. If it passes, in every sufficiently large
block at least

$$
c\,2^{(2.79+0.949(k-3))K}
$$

exponent tuples survive together, with $c>0$ depending on the bases.
The claim involves the individual factors and their full product.
It imposes no survival conditions on intermediate products.

For example, three factors of depth two cannot all survive with
their product, since $27^3\equiv3\pmod{32}$. Two of depth two and
one of depth three can, since $27^2\cdot7\equiv15\pmod{32}$.
Thus $3^a,11^b,7^c$ and $3^a11^b7^c$ admit arbitrarily long
simultaneous delays even though $3^m$ and $11^m$ never both
survive step five at a shared exponent $m$.

### Basic controls

Write $\alpha=\log_2 3$. If $s$ of the first $j$ inputs are odd,
the slope margin is $\alpha s-j$. Positive margin at every
nonempty prefix suffices for survival since
$2^jT^j(n)=3^s n+C$ with $C\ge0$. The [five-step test](Prime-classes.md)
gives the four allowed residues and each has at least four odd
inputs through step five. Odd powers preserve depth, which singles
out the residue $R(d)$ in that set. This proves necessity.

We use two facts from the [prime classification](Prime-classes.md).
First, at any precision $L\ge d+1$, odd powers of a depth-$d$ base
take all residues of that depth modulo $2^L$, each exactly once
as the odd exponent runs modulo $2^{L-d}$. Second, changing bit
$i$ of an input while preserving its lower bits toggles its parity
decision at index $i$, starting the indexing at zero. Thus for
$i\ge d+1$ we may freely prescribe that decision, one exponent
bit at a time. The forced beginning is $d$ ones followed by a zero.
The margin there is $h(d)=(\alpha-1)d-1>0$.

Suppose two factors are free to choose at index $i$ and the other
factors' next bits have been fixed. Toggling either free input bit
also toggles the product bit because the other factors are odd.
The attainable vectors of decisions for the two factors and the
product are therefore all four vectors of one XOR class, meaning
that the sum of the three decisions has prescribed parity.

If 111 is possible choose it. Otherwise we may put a single zero
on any of the three paths. Cycle the compulsory zeros over the
paths, starting in decreasing order of current margins at the
start of this procedure. This keeps every margin positive and
eventually makes all three arbitrarily large provided the starting
margins in decreasing order exceed

$$
1,\qquad 2-\alpha,\qquad 0.
$$

Indeed the first three compulsory zeros, even when consecutive,
cost at worst $1,2-\alpha,3-2\alpha$ on the respective paths
at their first loss. Each full cycle gains $2\alpha-3>0$
on every path. Extra 111 decisions only help.

### Extending a passing test

Order the depths so $d=d_1\le e=d_2\le\cdots$. Choose all factors
except the first two to have only ones after their forced prefix.
These choices are available at every finite precision.

If $e\le4$, take the prescribed first five decisions of all factors.
The product passes the five-step test. Each of the two shallowest
factors and the product has margin at least $4\alpha-5>1$.
The three-path control starts immediately.

If $e\ge5$, all factors except the first are $-1\bmod 2^e$.
There are an even number of them, so the product agrees with the first
factor for $e$ decisions. Choose each factor's maximal prefix
(all ones beyond its forced zero) through $e+1$ decisions. At step
$e$ the product has margin at least $h(e-1)>1$, so it survives
the next decision regardless of parity. At step $e+1$ the first
two factors have margins at least $h(e)>1$, and the product has
positive margin. This again permits the three-path control.
Section 3 gives the quantitative count.

## 2. Two factors and a powered product

Let $x=p^a$, $y=q^b$, where $p,q\equiv3\pmod4$ are positive,
$d=v_2(p+1)$ and $e=v_2(q+1)$. The order matters here.
For $r\ge1$ take

$$
x,\qquad y,\qquad w=x\,y^{2^r}.
$$

**Theorem.** Exactly the following classes force one of these
three starts to drop by step eight for every choice of positive
exponents.

| $r$ | $e$ | Obstructed $d$ |
|---:|---:|---|
| 1 | 2 | 2 or 4 |
| 1 | 3 | $d\le3$ or $d\ge8$ |
| 2 | 2 | $d\le3$ or $d\ge7$ |

In all other cases, at least $c\,2^{1.80K}$ exponent pairs
survive together in every sufficiently large block. In particular
**$x,y,xy^8$ always admit arbitrarily long joint delays** for
these bases. These statements concern the three specified starts.
The square $y^2$ itself drops by step two.

### Aligning the decisions

Take $a,b$ odd and set $s=e+r$. Then $v_2(w-x)=s$ by successive
squaring. At time $i$ for $x,w$ use time $i-r$ for $y$. Increasing
$y$ by $2^{i-r}$ changes $w$ at valuation exactly $i$ for
$i\ge s+1$, as shown below. Changing $x$ by $2^i$ also toggles
the next parity of $w$. Thus for $i\ge\max(d+1,s+1)$ the same
three-path control applies to the aligned decisions.

**Case $d<s$.** The $x,w$ decisions agree through step $s$ then
differ. Both have depth $d$. If $s\le4$ they cannot both have
the required residue $R(d)$ through step five. If $s\ge5$, take
the maximal prefix of $x$ through step $s+1$. Then $x,w$ have
margins $h(s)$ and $h(s-1)-1$ in some order, and $y$ has margin
$h(e)$. All earlier margins are positive. At least two margins
are greater than $2-\alpha$ and the largest exceeds 1, except
possibly for $e=2,s=5$. For that case take $i=7$, $y=11\bmod16$,
and $x=123,71,79\bmod128$ for $d=2,3,4$ respectively. The
three counts of ones for $x,y,w$ are $5,3,6$ in lengths $7,4,7$,
with positive prefix margins and sufficient final margins.

**Case $d=s$.** At $i=s+1$ the margins are $h(s),h(e)$ and
$(s+1)(\alpha-1)$ since $w$ is odd for its first $s+1$ decisions.
These suffice since $s\ge3$.

### The interval with only one free factor

**Case $d>s$.** Now $w$ has depth $s$. Before $i=d+1$, the
$y$-bit is free from $i=s+1$ on, but the $x$-bit is forced. Fix
$x=2^d-1$ at the needed precision during this interval.

Here is the two-path extension used to bridge that interval.
At aligned lengths $j=i-r$ and $i$, write $u,v$ for the odd
counts of $y,w$ and $z=(u+v)\bmod2$. It suffices to reach a
prefix with positive margins throughout, both final margins
above 1 and the larger above $1+z$.

To check the rule, the binomial expansion gives

$$
\frac{x((y+2^j)^{2^r}-y^{2^r})}{2^{j+r}}
\equiv x y^{2^r-1}\equiv1\pmod4.
$$

For terms of degree $k\ge2$, the valuation after division is
at least $j(k-1)-v_2(k)\ge2$ by
$k\binom{2^r}{k}=2^r\binom{2^r-1}{k-1}$ and $j\ge3$.
Thus adding $2^j$ to $y$ changes the two current iterates
modulo 4 by $3^u$ and $3^v$. These are exactly the two signs
in the [paired-bit argument](Paired-powers.md). On a match
choose both inputs odd. On a mismatch $z$ toggles. If $z=0$
beforehand choose the bit that forces a match next, then at the
next mismatch give the odd input to the previous loser.
When starting with $z=1$, give the first unpaired loss to the
larger margin. Throughout, both margins stay positive and at
least one exceeds 1. Indeed each complete mismatch pair gives
a net gain on each side, and at an intermediate matched step
the side that received the first one retains its gain.

This carries the two paths through $i=d+1$, where $x$ has
margin $h(d)>1$ since $d\ge4$. The three-path control can
take over. For any earlier seed ending at $i\le d$, compute
$w$ using $x=-1$ because only the residue modulo $2^i$ matters.

### Seeds and obstructions for $d>s$

For $e\ge5$, the forced margins at $i=s+1$ are $h(e)>1$ and
$h(s)>2$, sufficient for the two-path rule. For $e=2,s\ge9$
or $e=3,s\ge7$, take $y\equiv27$ or $7\pmod{32}$ respectively.
At $i=s+1+(4-e)$ the margin of $y$ is $4\alpha-5>1$,
and that of $w$ is at least $h(s)-(4-e)>2$. All intermediate
margins are positive. If $i>d$, take $x$ with its maximal
prefix through $i$ and start the three-path rule there instead.

The remaining finite table gives representative residues.
For the middle column start at $d=s+1$ and increase $d$ by
one for each entry. With $x=2^d-1$, take the listed $y$ and
apply the three-path test at $i=d+1$. For the last column let
$I$ be the first $d$ beyond the middle list. For **every**
$d\ge I$, use the listed $y$ with $x=-1$ through $i=I$ and
apply the two-path rule. An entry $\times$ means no surviving
prefix exists there.

| $(e,s)$ | $y$ for consecutive $d=s+1,\ldots,I-1$ | $I$ | $y$ for $d\ge I$ |
|---|---|---:|---:|
| (2,3) | $\times$, 27, 27, 27, 91, 347 | 10 | 91 |
| (2,4) | 11, 27 | 7 | $\times$ |
| (2,5) | 11, 27 | 8 | 27 |
| (2,6) | 11, 27, 27, 123, 251, 507 | 13 | 251 |
| (2,7) | 11, 27 | 10 | 27 |
| (2,8) | 11, 27 | 11 | 27 |
| (3,4) | 7, 39, 71 | 8 | $\times$ |
| (3,5) | 7 | 7 | 7 |
| (3,6) | 7 | 8 | 7 |
| (4,5) | 15, 47 | 8 | 111 |

For a $\times$ at precision $i$, enumerate the residues
$y=2^e-1\bmod 2^{e+1}$ modulo $2^{i-r}$. In each case one of
$y,w$ crosses below slope one by its stated length.
These obstructions require only $i=5,7,8$, respectively.
Every first slope crossing through step eight for inputs of
depth at least two is an actual drop by the small-value check
in the [paired proof](Paired-powers.md) and its [direct check for all
small inputs](../experiments/paired_powers.py). This proves both the
finite exclusions and the classification.

## 3. Counting simultaneous delays

The preceding constructions give arbitrarily large margins for
all starts after a fixed number of bits. Continue until every
margin exceeds $200{,}000+r$ and every factor's bits are free
(take $r=0$ in Section 1). The
large reserve simplifies the count. Its cost is absorbed into
the implicit constant.

In Section 1 leave three factors to control with the product.
Each of the other $k-3$ factors gets its own stream of binary
choices. After reading those choices, the attainable decisions
of the remaining three factors and product are all eight vectors
of one fixed XOR class, by the same toggling argument as for
two factors. In Section 2 there are just three aligned starts
with four available vectors of one XOR class.

Use two streams of vectors, one for each parity of the number
of zeros required this step. In any stream take consecutive
blocks of 60,000 choices with the indicated counts. A count for
a given number of zeros is **per vector** of that type.

| Stream | 0 zeros | 1 zero | 2 zeros | 3 zeros | 4 zeros |
|---|---:|---:|---:|---:|---:|
| Single factor | 37,860 | 22,140 | | | |
| Three entries, even | 26,790 | | 11,070 | | |
| Three entries, odd | | 18,930 | | 3,210 | |
| Four entries, even | 18,120 | | 6,580 | | 2,400 |
| Four entries, odd | | 11,430 | | 3,570 | |

Every full block gives every affected path 37,860 ones.
Its gain is positive since $3^{37860}>2^{60000}$. Each path
appears in at most two streams, so unfinished blocks can cost
at most 120,000 in margin. All chosen prefixes therefore survive.

Choose each block independently and uniformly among its allowed
permutations. Direct multinomial counts give more than
$2^{56940}$ choices for a singleton block, $2^{108000}$ for
either three-entry block, and $2^{167400}$ for either four-entry
block. The resulting exponent bits determine all consumed
symbols, since the parity class is determined before choosing
the vector. Over $n$ aligned positions, each singleton consumes
$n$ symbols and the two vector streams consume $n$ in total.
Losing at most one full block of information per stream, the
probability of any specified continuation is bounded above by

$$
C\,2^{-(2.79+0.949(k-3))n}
\quad\text{or}\quad C\,2^{-1.80n},
$$

respectively. Reciprocals bound the number of different
continuations from below.

Extend through position $K-1$ on the product. This prescribes
$K$ decisions on every start except $y$ in Section 2, which has
$K-r$. Even if all $r$ remaining decisions on $y$ are even, its
margin stays positive by the initial reserve. These lengths
prescribe at most $K$ low exponent bits on every factor, and
$n=K+O(1)$ with constants depending on the fixed parameters.
Complete the unused low bits arbitrarily and set exponent bit
$K$ to 1. This proves both quantitative bounds.

The finite arithmetic, including the seed table, is reproducible
with `python3 experiments/three_product_control.py` from the
repository root. The existence of long joint delays concerns
different exponent tuples at increasing precisions. It does not
assert that any one integer stays above its start forever.
