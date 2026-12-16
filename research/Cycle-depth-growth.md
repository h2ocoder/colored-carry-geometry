# A power mismatch at arbitrary depth on a single cycle

[Exact checker](../experiments/cycle_depth_growth.py) · [Block decomposition](Cycle-drop-bridge.md) · [Continued fractions](Cycle-product-band.md) · [Four distinct factors and targets](Cycle-height-exclusion.md)

Use the shortened Collatz map $T(x)=x/2$ on even inputs and
$T(x)=(3x+1)/2$ on odd inputs. Write $\tau(x)$ for the first
time strictly below the start, or infinity. Let
$d(x)=v_2(x+1)$ count the consecutive odd inputs at the beginning.

**Computer-assisted theorem.** Suppose a positive integer cycle
has minimum $m\ge 2^{71}$, least period $N$ and odd count $s$.
Suppose either $s\le 2^{16384}$ or $m<2^{16500}$. No height
ratio restriction is required. The cycle has two distinct odd
states $x,y$ at the same depth $2\le d\le d(m)$ and an odd exponent $u$ such that
$$
 \begin{gathered}
  3\le u<2^{t-d},\qquad t<N,\\
  x^u\equiv y\pmod{2^t},\qquad x\not\equiv y\pmod{2^t},\\
  \tau(x)>t,\qquad \tau(y)=\tau(x^u)=t .
 \end{gathered}
$$
The congruence and the drop times hold for every positive lift modulo
$2^{t-d}$. Both $x,y$ belong to the cycle. One can be chosen on
the initial consecutive odd steps from the minimum, including
the minimum itself as a possibility. There is no claim
that $x^u$ does. A nonminimal state may fall and still stay
above the cycle minimum. Thus the theorem does not exclude a
cycle. The lower cutoff may be supplied by
[Barina's computational verification](https://doi.org/10.1007/s11227-025-07337-0).
The two cutoffs enter the arithmetic step and §6 respectively.
The case with both $s>2^{16384}$ and $m\ge2^{16500}$ remains
open at unbounded depth.
The [earlier depth-ten result](Cycle-depth-ten.md) has no period
cutoff.

The main idea is to bound **how many small inputs can occur in
one block** if every shorter depth has uniform behavior. To do
so we count prefixes of a given binary length, even if the
blocks they begin are arbitrarily long. In particular the prefix
bound $(99/80)^t$ in §3 is independent of both the depth and
the period. We use sharper finite counts at short lengths.

## 1. Reduction to a counting problem

Put $\alpha=\log_2 3$ and $\beta=\alpha-1$. The margin at
time $t$ with $k$ odd decisions is $k\alpha-t$. End a block
at the first negative margin. This time is at most $N$ at
every start, since the slope over a full turn is below one by
the positive additive correction. A block with $k$ odd inputs
has length and deficit
$$
 n(k)=\lfloor k\alpha\rfloor+1,\qquad \delta(k)=n(k)-k\alpha .
$$
It ends with an even decision. In particular $n(0)=1$.
All proper nonempty prefixes have positive margin and raise
the starting value.

Call a depth uniform if all its occurrences on the cycle have
the same block length, equivalently the same odd count.
Assume all depths below $d$ are uniform and choose a shortest
block at depth $d$. By [§2 of the block proof](Cycle-drop-bridge.md)
the block consists of one opening odd input followed by
complete lower-depth blocks, its children. No interior input
can have depth at least $d$. Indeed from any interior input
the suffix ends with negative relative margin, and a depth
at least $d$ would supply a shorter depth-$d$ block. Every
child has the same property recursively by uniformity.
The first child has depth exactly one less than the parent.

A single list of fixed odd counts, called a profile, therefore
governs all the nodes of this tree. It starts $0,1$ and is
strictly increasing with depth. At each parent the sum of
the child deficits stays below $\beta$ until the last child.
If the first child has $f\ge1$ odd inputs then the parent has
at most
$$
 P(f)=1+f+\left\lfloor \frac{\beta}{r(f)-\alpha}\right\rfloor,
 \qquad r(f)=\min_{1\le j\le f}\frac{n(j)}j .                 \tag{1}
$$
In fact, even at a larger parent, the opening odd input
together with all direct children of odd count at most $f$
accounts for at most $P(f)$ odd inputs. The nonfinal ones
use less than $\beta$ total deficit, and at most one is final.

We prove that any such block with at most $2^{16384}$ odd
inputs, read at **any** integer start $y\ge2^{71}$ having the
prescribed decisions, gives a true first drop. Only the profile
and the decomposition of the copied word are needed.

## 2. Counting complete blocks

We bound the number of words of each size within one fixed
profile. The bounds are uniform over profiles. At a given
parent size $i$ we take a **maximum** over possible first
child sizes $f$, since only one applies in that profile. Inside
a child list we allow any size from zero through $f$, even
sizes absent in the profile.

Write $A_i$ for the resulting recursive bound with $A_0=A_1=1$.
For first child $f\ge1$, start with $f+1$ odd inputs, length
$1+n(f)$ and multiplicity $A_f$. At each child boundary with
$j$ odd inputs, either the length is $n(j)$ and we record a
complete block, or it is $n(j)-1$ and we continue. These are the
only cases because every live margin is between zero and
$\beta$ and the last deficit is at most one. From a continuing
boundary add a child of any size $a\le f$, increasing the
length by $n(a)$ and multiplying the multiplicity by $A_a$.
A zero-size child always closes the block. Sum multiplicities
at each size and status, then maximize the complete counts
over $f$. This defines $A_i$ inductively since $f<i$.

We also need two counts for lists of **additional** children
with total odd size $i$. Set $B_0=H_0=1$. For $i>0$, let
$B_i$ count lists with total deficit strictly below $\beta$.
Their length must be $n(i)$. Allowing one final child of
any deficit, let $H_i$ bound the multiplicity for either
fixed length $n(i)$ or $n(i)+1$. More precisely form
$$
 X_i=A_i+\sum_{\substack{1\le j<i\\n(i-j)+n(j)=n(i)}} B_{i-j}A_j,
 \quad
 Y_i=\sum_{\substack{1\le j<i\\n(i-j)+n(j)=n(i)+1}} B_{i-j}A_j.
$$
Then $B_i=X_i$ if $\delta(i)<\beta$ and zero otherwise, and
$H_i=\max(X_i,Y_i+B_i)$. The last summand allows a final
zero-size child. For size zero the empty list and a single
zero-size child have different lengths. In particular a parent
of size $n=f+1+t$ with first child $f$ has at most $A_f H_t$
possible words. Here $n$ as a scalar denotes an odd count.

### Bounds at all sizes

Set $K=400$, $r=7/5$, $\epsilon=1/100$, $q=64$. For $i\ge K$
we prove the following bounds.
$$
 A_i r^{-i}\le\epsilon/i^2,\qquad
 B_i r^{-i}q^{-\delta(i)}\le16\epsilon/i^2,\qquad
 H_i r^{-i}\le17\cdot729\epsilon/i^2 .                       \tag{2}
$$

The checker verifies these through $2K$. For the first bound
it also checks all contributions from first children $f<146$
at every possible parent size using (1), at most 4211.
Here and below $q^{-\delta(i)}=(3^i/2^{n(i)})^6$ is rational.

For induction consider $n>2K$ and first bound $A_n$.
For $146\le f<K$ we have $t\ge K$ and $n/t\le2$.
The check $4\cdot17\cdot729 A_f\le r^{f+1}$ and (2) at $t$
suffice. For $f\ge K$, $t<K$, use
$H_t(1+(t+1)/K)^2\le r^{t+1}$ checked at those $t$.
For $f,t\ge K$ use both bounds at smaller indices and
$17\cdot729\epsilon(2/K+1/K^2)^2<r$ since
$n/(ft)\le2/K+1/K^2$.

For the remaining bounds write
$a_i=A_i r^{-i}q^{-\delta(i)}$, $b_i=B_i r^{-i}q^{-\delta(i)}$.
For $n>2K$ the checker and induction give
$$
 \sum_{1\le j\le n/2}\left(\frac n{n-j}\right)^2 a_j<4/5,
 \qquad
 \sum_{1\le j\le n/2}\left(\frac n{n-j}\right)^2 b_j<5/4.
$$
Indeed for $j<K$ replace $n$ by $2K$ in the weight, and for
$j\ge K$ use $4$ and $\sum_{j\ge K}j^{-2}\le1/(K-1)$.
Thus the weighted sum
$a_n+\sum_{j=1}^{n-1}a_j b_{n-j}$ is at most
$(1+16\cdot4/5+5/4)\epsilon/n^2<16\epsilon/n^2$ by splitting
the convolution in half. The terms giving $b_n$ form a
subsum because deficits add. To bound the weighted lists
for $H_n$ include a further $b_n/q$ for the last even input.
Undoing the deficit weight costs at most $q^{1+\beta}=729$,
since the nonfinal deficits sum to less than $\beta$.
This proves (2).

## 3. Prefix bounds independent of depth

For a fixed profile and depth, there are at most $R^l$
prefixes of length $l$ among the corresponding block words,
where $R=99/80$ and $R^\alpha>r$.
We prove this by increasing odd size. If the prefix ends in
the opening odd decision or its compulsory child, use the
inductive bound. Otherwise, after these $1+n(f)$ decisions
there is a list of complete children of total size $j$,
and a positive prefix of length $v$ of one further child,
possibly that entire child. Write $L_0=0$ and $L_j=n(j)$ for
$j>0$. The length is $l=1+n(f)+L_j+v$.

When $f\ge61$, sum the bounds $A_f B_j(f+1)R^v$ over $j$.
Here $f+1$ bounds the number of possible last child sizes.
By (2) and the finite checks,
$$
 \sum_{j\ge0} B_j/r^j <7,\qquad 7(f+1)A_f\le r^f.
$$
The first inequality uses $q^\beta<27$ on the tail where
$B_j>0$. Dividing by $R^l$ proves the prefix bound in this case.

For $1\le f\le60$ use the same sum with $(f+1)R^v$ replaced
by the sum of individual prefix bounds for sizes $0$ through
$f$ whose lengths reach $v$. The function called
**prefixes** in the checker tabulates these bounds recursively.
For size $i$ it takes the smaller of $2^l$, $A_i$, and the
largest prefix bound from first children $1\le f<i$.
Sizes zero and one have unique words. For these short rows
only $j<K$ is needed. For a general parent with $f\le60$,
the checker bounds the contribution of $j<K$ by $R^l$,
or by $R^l/2$ if $l-1-n(f)>n(K-1)$. This latter range is
the only one where $j\ge K$ can contribute. There is at most
one such $j$ for each $v\le n(f)$, and the remaining
contribution divided by $R^l$ is at most
$$
 \frac{A_f}{r^f}(f+1)n(f)\frac{16\epsilon\cdot27}{K^2}<1/2
$$
by (2) and the last finite check. This proves the stated
bound for arbitrary depths and lengths.

## 4. From prefixes to small integer visits

Consider any reading of the block with distinct inputs.
Let $C_l$ bound the number of odd inputs below $2^l$.
For $l\ge72$ choose $h$ to be the least depth with block
length at least $l$. If none exists the entire block has
fewer than $l$ inputs. Otherwise write $f$ for the odd size
at depth $h-1$, so $n(f)<l$.

Every node of depth $h+a$ begins with $a$ ones followed by a
depth-$h$ word, by following the compulsory first children.
Let $G_f(v)$ be an upper bound for the number of prefixes of
length $v$ of the latter words, taking the minimum with
$R^v$ from §3 if necessary. For fixed $a<l$ this gives
at most $G_f(l-a)$ distinct length-$l$ prefixes. All $a\ge l$
together give one all-ones prefix. Two inputs with the same
prefix agree modulo $2^l$, since each matching step removes
one factor of two from a difference. Among inputs below $2^l$
a given prefix occurs at most once.

Charge each odd input to its nearest ancestor of depth at least
$h$, including itself if applicable. When the input is below
$2^l$, the ancestor is too, since every nonempty proper prefix
of the ancestor has positive margin. By (1) each charged node
accounts for at most $P(f)$ odd inputs. Thus we may take
$$
 C_l=\max\left(l,\ \max_{f\ge1,\ n(f)<l}
                       P(f)\sum_{v=0}^l G_f(v)\right),\qquad
 C_l\le 6P(l)R^l                                             \tag{3}
$$
using §3 and $R/(R-1)<6$. The count is uniform in the depth
and still holds if many other inputs greatly exceed $2^l$.

### Tighter finite bounds for $72\le l\le800$

Here the checker uses **prefix_tables** and **visit_bounds**
for (3). We give the recurrence to make explicit which
restrictions a fixed profile supplies. Let $U_i(v)$ bound
prefixes of length $v$ at size $i$, set to zero for
$v>n(i)$. Sizes zero and one have unique words. Working in
increasing $f$, put $O(v)=\max(1,\max_{g<f}G_g(v))$ where
the inner maximum runs over positive $g$. All child sizes
$i\le f$ have prefix count at most $O(v)$, since their
compulsory child is smaller than $f$. For the last child
in §3 use the sharper bound
$$
 V_f(v)=\min\left(
 \sum_{i=0}^f U_i(v),\
 1+[v=1]+\sum_{d=1}^{v-1}\min(2^{v-d-1},O(v))\right).
$$
Indeed depths $\ge v$ give a single all-ones prefix and
depth zero has length one. Each intermediate depth has just
one size in the fixed profile, and starts with $d$ ones
and a zero. This second bound counts distinct prefixes rather
than labels for the last child.

Start $G_f(0)=1$. Up through $1+n(f)$ decisions use
$G_f(v)=U_f(v-1)$. If the compulsory child closes the parent,
the remaining entries are zero. Otherwise put
$$
 G_f(1+n(f)+s)=A_f\sum_j B_j V_f(s-L_j),\quad s>0,
$$
summing over $L_j<s$ with $j=0$ or
$n(f+j+1)=n(f)+n(j)+2$. The latter condition says that the
parent is still live after $j$ extra odd decisions, before
the final child prefix. Take
$U_{f+1}(v)=\min(A_{f+1},\max(O(v),G_f(v)))$ on its length
range. This is an upper bound since the first child can have
any smaller positive size. In particular (3) gives
$C_{72}=1\,309\,318\,000$ and
$C_{115}=15\,821\,184\,328\,448$.

## 5. The first negative margin is a true drop

Induct on the root depth. Depths zero and one drop immediately
or in two steps at the stated sizes. For a higher depth, any
reading of the specified block from $y\ge2^{71}$ has **distinct
inputs before the end**. Indeed if two such inputs coincide,
the part between them is a closed cycle strictly above $y$,
because every nonempty proper prefix increases $y$. The least
value in that cycle occurs at an interior node. Each input of
the word is the start of a node, even inputs included. This
interior node has lower depth and inherits the fixed profile
and the upper bound on odd count. By induction it must drop
below its own start, impossible on the closed cycle. Thus (3)
applies to the entire copied word.

Put $b=\lfloor\log_2 y\rfloor$, so the root depth satisfies
$d\le b+1$. For any prefix the base-two logarithm of the
ratio of its output to $y$ is its margin plus the correction
$$
 E=\sum_{\text{odd inputs } x}\log_2(1+1/(3x))
    <0.49\sum_{\text{odd inputs } x}1/x
$$
for a nonempty sum. Every prefix has margin at most $d\beta$
by induction down the parse tree, since the starting margin
of any child is at most $\beta$ above the start of its parent.

We recall the [continued fraction certificate](Cycle-product-band.md)
for the given period range. For $1\le k\le2^{16384}$ it gives
$$
 \delta(k)>1/(8230k).
$$
The coefficient check is rerun here. When $b\ge32782$,
$E<k/(2\cdot2^b)<1/(8230k)$ for the whole word,
so its last margin gives a true drop.

For smaller $b$ put
$$
 t=b+1+\lceil(585d+72)/1000\rceil,\qquad
 W=0.49\left(\sum_{i=b+1}^{t} C_i 2^{-i}+ C_t2^{-t}\right).
$$
As long as the inputs of a prefix are below $2^t$, its
correction is at most $W$. Indeed an input in
$[2^{j-1},2^j)$ is included in every count with $i\ge j$,
and $\sum_{i=j}^t2^{-i}+2^{-t}=2^{1-j}$.
If $W<0.072$, no state can reach $2^t$. The first such
state would have base-two logarithm below
$b+1+d\beta+0.072\le t$, using only its preceding inputs.
Thus the full block has odd count $k\le C_t$ and correction
at most $W$. It suffices to prove $8230 C_t W<1$, or to
use a sharper deficit bound.

**For $500\le b<32782$**, $t\le8b/5$ and (1) gives
$P(i)\le5000i^2$ for $i\le t$ by the continued fraction bound.
Use (3) to obtain
$$
 C_i\le2^{17}b^2 R^i,\qquad W\le2^{18}b^2 (R/2)^b.
$$
The latter follows by a geometric sum. Since $R^{13}<16$,
$$
 8230 C_t W < 2^{49} b^4 2^{-b/5}<1.
$$
The last expression decreases from below one at $b=500$.

**For $71\le b<500$**, the checker tries every
$2\le d\le b+1$ using the finite counts in §4. It first
checks $W<0.072$ and tests the sufficient inequality above.
If needed it finds adjacent fractions $p/q'<\alpha<a/c$
with
$a q'-cp=1$ and $c\le C_t<c+q'$. Both denominators are
at most $C_t$. Every fraction $n(k)/k$ with $1\le k\le C_t$
lies at or above $a/c$, since no denominator below $q'+c$
occurs strictly between the neighbors. Its integer vector is
therefore $j(a,c)-i(p,q')$ with $j\ge1$, $i\ge0$ integers
by the determinant. Hence $\delta(k)\ge a-c\alpha$.
The second test compares $W$ with this absolute deficit,
using the rational enclosure from
[the depth-nine checker](../experiments/cycle_depth_nine.py).

Only the following cases require a direct check.

| $b$ | Remaining depths $d$ |
|---:|---:|
| 71 | 62–72 |
| 72 | 62–73 |
| 73 | 60–74 |
| 74 | 65–75 |
| 75 | 64–76 |
| 76 | 62–77 |
| 77 | 76–78 |

Write $y=2^d u-1$ with $u$ odd. In these ranges $u\le2^{15}$.
The checker tries all 28,674 eligible starts. After the first
$d$ steps the value is $3^d u-1$. The maximum observed true
first drop is at step 539. In particular a negative margin
occurs before $2^{20}$ since a true drop requires negative
margin. Its first occurrence is itself a true drop by
$8230\cdot 2^{40}<2^{72}$ and the bound
$E<k/(2\cdot2^{71})$ at that occurrence.

This completes the depth induction. The whole argument applies
to any start above the lower cutoff sharing the block word.

## 6. Returning to the cycle

Let $D=d(m)$. We have $D\ge2$ since an odd minimum greater
than one with $m\equiv1\bmod4$ would drop in two steps.
Choose the first nonuniform depth $d\le D$,
or take $d=D$ if there is none. Every lower depth is uniform.
We must verify the odd-count cutoff for the shortest block at
depth $d$. When $s\le 2^{16384}$ this follows from the least period.

When $m<2^{16500}$, use instead the [cycle drift bound](Cycle-visit-count.md).
On every segment of length at most $N$ the base-two correction
is below $0.072$. On the initial odd run at the minimum,
take the state $z$ of depth $d-1$, so
$z+1=(3/2)^{D-d+1}(m+1)$. The block at $z$ has maximum
margin at most $(d-1)\beta$. Every input in it is below
$$
 2^{0.072}(3/2)^D(m+1)\le 2^{0.072}(m+1)^\alpha<2^{26154},
$$
because $2^D\le m+1$ and $\alpha<1.585$. By (3) its odd
count $f$ is at most $6\cdot5000\cdot26154^2 R^{26154}<2^{8100}$,
using $P(26154)\le5000\cdot26154^2$ from the continued
fraction check. Uniformity at depth $d-1$ makes this the
compulsory child size for the shortest block at depth $d$.
By (1) that block has at most
$P(f)\le5000 f^2<2^{16384}$ odd inputs, as required.

Now §5 makes the shortest block at depth $d$ fall. Thus $d$
must be nonuniform, since otherwise the minimum itself would
have such a block. A shortest block starts at some $y$ and ends
at time $t$. Another start $x$ there has a longer block, so
$t<N$, $x$ survives through $t$ and $y$ first drops at $t$.
The words differ, hence their inputs disagree modulo $2^t$.

Put $h=D-d$. The ascent from the minimum visits depth $d$ at
$$
 a=T^h(m)=(3/2)^h(m+1)-1.
$$
If its block is shortest, choose $y=a$. Otherwise choose $x=a$.
At $d=D$ the latter case is compulsory, since $m$ cannot drop.

The [odd-power identity](Cycle-drop-bridge.md) gives
$v_2(x^a-1)=d+v_2(a)$ for even $a>0$, since $d\ge2$.
Thus the odd exponents below $2^{t-d}$ give each residue of
depth $d$ exactly once modulo $2^t$. Select the exponent
matching $y$. It cannot be one, and §5 forces the same first
drop for the corresponding power and every positive lift.
This proves the theorem.

### Transferring the split to a power of the minimum

Let $b$ be the other endpoint of the split, so $\{a,b\}=\{x,y\}$.
There is a unique odd $3\le v<2^{t-d}$ satisfying
$$
 m^v\equiv 2^h 3^{-h}(b+1)-1\pmod{2^{t+h}}.
$$
In fact the right side has depth $D$ and differs from $m$
modulo $2^{t+h}$ since $a$ differs from $b$ modulo $2^t$.
Use the same odd-power identity at depth $D$. After the first
$h$ odd steps it follows that $T^h(m^v)\equiv b\bmod 2^t$.
This start is at least $2^{71}$. If $b$ is the shorter side,
§5 forces a drop at time $t$ for the copied word. On the longer
side every prefix through $t$ has positive margin. Hence
exactly one of $T^h(m)$ and $T^h(m^v)$ drops by step $t$
relative to its own shifted start. This also holds for all
positive lifts of $v$ modulo $2^{t-d}$.

Run these checks from the repository root with assertions
enabled, using Python 3.9 or later. The first certifies the
drift bound used for the additional minimum range in §6.

```bash
python3 experiments/cycle_visit_count.py
python3 experiments/cycle_depth_growth.py
```

