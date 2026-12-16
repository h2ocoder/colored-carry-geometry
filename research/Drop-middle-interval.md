# How much can the missing middle change the minimum?

[Exact checks](../experiments/drop_middle_interval.py) ·
[Reading the minimum from both ends](Drop-spine-crt.md) ·
[The first-drop tree](Drop-overlap-avoidance.md)

In an integer return, the part we read from the beginning gives a
binary residue and the part we read backwards from the end gives
a ternary residue. The modulus varies with the way the blocks are
arranged. There is a coordinate in which the dependence on this
arrangement disappears from the **spacing**. The starting position
of the resulting lattice still depends on the arrangement.

## 1. A placement-independent spacing formula

Use shortened Collatz bits. Fix counts $s,N$ of odd inputs and
total steps in a proposed nontrivial positive integer cycle, and put
$$
 z=3^s/2^N=2^{-\delta}<1,\qquad \delta=N-s\log_2 3 .
$$
Cut the word at its minimum $m$ and read a prefix $L$ and a suffix
$R$, leaving an unexposed middle $I$. Write their affine maps in
time order as
$$
 L(x)=a x+c,\qquad I(x)=\lambda(x+B),\qquad R(x)=b x+f.
$$
Here $B$ is the additive constant of the middle divided by its
slope. For a word with $d$ ones and integer numerator offset $C$
it equals $C/3^d$. In particular $a\lambda b=z$. Expanding
$m=R(I(L(m)))$ proves
$$
              \boxed{zB=a(1-z)m-af-zc.}                       \tag{1}
$$

Suppose $L$ has $k$ bits and $d_L$ ones, and $R$ has $d_R$
ones. Put $E=d_L+d_R$. Integrality of $L(m)$ and of $R^{-1}(m)$
fixes $m$ modulo $M=2^k3^{d_R}$. The two numerator slopes
that need inverting are a power of three modulo $2^k$ and a
power of two modulo $3^{d_R}$ respectively. Write $r$ for the
least nonnegative solution. Substituting $m=r+Mj$ into (1)
gives the possible values
$$
       a(1-z)r-af-zc+j\,\underbrace{3^E(1-z)}_{\text{spacing}}.  \tag{2}
$$
Indeed $a=3^{d_L}/2^k$, so $aM=3^E$. Reading one extra odd
input on **either** side triples the spacing. Reading a zero
leaves it unchanged. This identity does not require assumptions
about first drops or restrictions on the pattern of the middle.

## 2. Uniform bounds for the unknown part

For the remaining claims assume the [tree hypotheses](Drop-spine-crt.md#1-three-finite-exclusions).
No two odd first drops at the same occurrence have both distances
divisible by two or both by three, and at most four halvings occur
between consecutive odd inputs. Assume $I$ is an entire complex
block. Use $O=11$, $A=110$, $S=1$ and $H=1000$. A complex block
begins with $O$, ends with $H$, and has among its children one
$S$, at most four $A$ and possibly further complex blocks.
A complex child starts above $9/4$ times the start of its parent.
All children increase from start to end.

For each complex node in $I$, give it depth $i$ relative to $I$,
with $I$ itself at depth zero. Put
$$
 W=\sum_{\text{complex nodes in }I}(4/9)^i,\qquad
 K=5-4(8/9)^5,\qquad K_0=5K/9 .
$$
Then
$$
                \boxed{\quad 5z/9< z B < K_0 W .\quad}        \tag{3}
$$
Consequently the upper bound may be replaced by $K<2.781$ if
the complex nodes form a single line, or by $5K$ if each complex
node has at most two complex children. A bound on the height of
the excursion is unnecessary.

**Proof.** The first two bits alone contribute $5/9$ to $B$.
Subsequent odd steps add strictly positive terms. For the upper
bound, put $u=L(m)$ and
$$
        G=\prod_{x\text{ odd in }I}\left(1+\frac1{3x}\right).
$$
Then $B=u(G-1)$, and the product over the whole orbit is $1/z$.
It follows that $zB\le u(1-1/G)\le u\ln G$.

Assign each node the odd inputs in its own $O,S,H$ and its
simple children $A$. If its start is $v$, delete the complex
children. Since their endpoint gains are positive, this can only
decrease the remaining formal input values, by monotonicity of
the prescribed maps. This comparison uses the affine maps even
if a deletion changes the parity of an intermediate input.
The product of correction factors on the assigned inputs is
therefore at most the product for the shortened word. That
product equals $1+B_{\rm bare}/v$. Its normalized offset is at
most $K_0$, as can be checked in the 15 words
$O A^p S A^{b-p} H$ with $0\le p\le b\le4$.
Indeed moving $S$ past one $A$ to the right increases the offset,
since $AS$ and $SA$ have equal slope and normalized offsets
$5/9+(8/9)/3$ and $1/3+(2/3)5/9$ respectively.
The largest offset is that of $O A^4 S H$, equal to
$$
             5/9+(4/9)(5/9)\sum_{i=0}^4(8/9)^i=K_0 .
$$
Each node contributes less than $K_0/v$ to $\ln G$.
Since $v\ge (9/4)^i u$, summing proves (3). For a line,
$W\le9/5$. At most two complex children give $W\le9$.

## 3. What this forces

For known $s,N,L,R$ in the single-line case, if
$$
                     3^E(1-z)\ge K-5z/9 ,                      \tag{4}
$$
there is **at most one** positive integer minimum compatible
with this exterior and any middle of the required shape. Find
the first lattice point in (2) strictly above $5z/9$ and reject
if it reaches $K$ or gives a nonpositive minimum. With up to two
complex children use $5K$ in place of $K$. With no degree bound
one can use any valid upper bound on $W$.

For instance take $s=14936,N=23673$, the counts of the
[explicit rational orbit](Drop-spine-spacing.md#1-a-finite-return-and-its-closest-call).
For a putative integer cycle with a single line of complex blocks,
the [forced simple counts](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
start with 3 and 4. One outer level exposes ten odd steps. Then
$$
  3.65199<3^{10}(1-z)<3.65200,\qquad K-5z/9<2.225 .
$$
There are eight possible outer orders, including the option to
put $S$ next to last. Five pass this relaxed one-level interval
test, giving $27883,30799,31471,31471,33391$.
Two levels expose 22 odd steps. **None of the 80 orders passes.**
These counts were already excluded for this class by the previous
lower bounds. They provide a test of the mechanism on an actual
rational return, with its interior still unread. The checker
also verifies (1) at twelve successive cuts of that return.

### A bound on how many integer cycles could remain

There is an asymptotic consequence at fixed counts. Let
$g=\log_2(9/8)$, $\tau=6-1/g$ and let $s,N$ vary with
$\delta\to0^+$. Under the single-line hypotheses, the number
of distinct integer cycles at those counts is
$$
                 O\!\left(\delta^{-\gamma}\right),\qquad
 \gamma=\frac{g}{\ln 9}
       \big(\tau\ln c_3+(1-\tau)\ln c_4\big),                 \tag{5}
$$
where $c_3,c_4$ are the numbers of allowed placements at a
nonterminal level with three or four simple children.

| Allowed orders | $c_3$ | $c_4$ | Upper bound for $\gamma$ |
|---|---:|---:|---:|
| All orders allowed by the tree | 8 | 10 | 0.17609 |
| $S$ last | 4 | 5 | 0.12249 |
| $S$ last, one or two simple children before the inner block | 2 | 2 | 0.05361 |

To see this, expose
$$
          J=\left\lceil\frac{g\ln(1/\delta)}{\ln9}\right\rceil+3
$$
levels from the outside. At depth $j\le J$ let $Q_j$ be twice
the number of removed levels plus the number of their simple
children. The log slope of all removed parts combined is
$Q_jg-j$. The remaining block has actual log gain nonnegative
and less than $g$ plus the correction of its opening. This last
bound follows from $2y<T^2(u)$ for a block from $u$ to $y$.
All corrections sum to $\delta$, so
$$
                       0<j-Q_jg<g+\delta .
$$
By the [two-sided logarithm bound](Drop-free-excursions.md#1-an-elementary-two-sided-bound),
$j-\lfloor j/g\rfloor g\gg J^{-40}>\delta$ uniformly for
$1\le j\le J$ once $\delta$ is small enough. Hence
$Q_j=\lfloor j/g\rfloor$. A line ending at or before $J$
would give $j-Q_jg=\delta$ at its terminal level, impossible
by the same bound.

We have $E=2Q_J$, so
$3^E(1-z)=9^{\lfloor J/g\rfloor}(1-2^{-\delta})$ satisfies
(4) for small $\delta$, using $1-2^{-\delta}\ge\delta/2$
for $0<\delta\le1$. Among the $J$ exposed levels exactly
$6J-Q_J=\tau J+O(1)$ have three simple children, the rest
four. The number of exteriors is their product of choice
counts, giving (5). Every integer minimum determines its
entire forward orbit, so uniqueness per exterior suffices.

The interval can contain one lattice point even if it contains
very few on average across different words. The remaining
problem is to exclude that last point, or to show it fails a
deeper lift. Neither (4) nor (5) establishes a universal exclusion.

Run the checks from the project root with

~~~bash
python3 experiments/drop_middle_interval.py
~~~
