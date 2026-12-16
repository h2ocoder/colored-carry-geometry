# Repeated pairs force two drops to share a multiple of 72

[Exact checks](../experiments/drop_paired_excursions.py) ·
[Single destinations](Drop-single-rigidity.md) ·
[Earlier rational examples](Drop-rational-cycles.md) ·
[Universal period bound](Drop-elementary-period.md)

In a perfectly paired cycle the [landing tree](Drop-single-rigidity.md)
forces at least one run of five $110$ words followed by an additional
halving. Here we study what happens if the **entire cycle** is made of
runs of this form, with arbitrary positive run lengths. Write the
cyclic shortened word as
$$
        D_{j_1}D_{j_2}\cdots D_{j_h},\qquad
        D_j=(110)^j0,\quad j\ge1 .                             \tag{1}
$$
A 1 applies $(3x+1)/2$ to an odd input and a 0 halves an even input.
Equivalently, the odd-to-odd halving counts come in pairs $(1,2)$
or $(1,3)$. A cycle must contain at least one $(1,3)$, since the
other pair always increases its start.

Let $s$ count odd states and $N$ all shortened steps in the least
period, and let $m$ be the minimum. A first drop stops at the first
later value below its start. Count only odd starts. At each destination
$y$ let $c_y$ count the first drops whose distance to $y$ is divisible
by three, and write $E=\sum_y(c_y-1)_+$.

**Theorem.** For every positive integer cycle of the form (1), put
$r=\min_i j_i$. Then

* $E=\#\{i:j_i\ge6\}-1$ and $E\ge1$. In fact $E$ grows at least
  logarithmically in $s$, with an explicit bound in §2.
* Every distance counted by $c_y$ is divisible by $72^r$. In
  particular, at least two different starts have the **same first-drop
  destination** and distances both divisible by 72.
* If $m\ge2^{71}$, then $s\ge2{,}849{,}242{,}656{,}677{,}982$.
  No positive multiple of the test counts
  $(72{,}057{,}431{,}991,\ 114{,}208{,}327{,}604)$ is possible.

These conclusions have no upper bound on the period or the height
of the excursion. The hypothesis (1) is a restriction on the word.
Perfect pairing alone has not been shown to imply it.

## 1. Reading off the two distances

Put $n=\sum_i j_i$, so $s=2n$ and $N=3n+h$. The successive pair
boundaries will be called valleys. If $v$ is one of them, the
shortened path through its $110$ is
$$
 v,\qquad P(v)=\frac{3v+1}2,\qquad
 \frac{9v+5}4,\qquad A(v)=\frac{9v+5}8.
$$
Call $P(v)$ the peak. Its first drop ends at $A(v)>v$.
No earlier odd start can first drop there, since it would have
had to survive the smaller $v$. Thus each of the $n$ peaks gives
a distinct single destination. By the [tree bound](Drop-landing-tree.md)
this is the maximum $s/2$. The same reasoning applies to rational
cycles with odd denominators and minimum at least 256.

Let $z_i$ denote the initial valley of $D_{j_i}$. All other valleys
inside that block increase until the extra halving sends the orbit
to $z_{i+1}$. Hence the minimum is among the $z_i$, and the first
drop from **any** valley occurs at a block boundary. Since
$A(v)+5=(9/8)(v+5)$, consecutive block boundaries obey
$$
       8^{j_i}(2z_{i+1}+5)=9^{j_i}(z_i+5).                    \tag{2}
$$
For integers this gives
$$
   z_i\equiv-5\pmod{8^r},\qquad 2z_i\equiv-5\pmod{9^r}
                 \qquad\text{for every }i.
$$
All boundaries therefore belong to a single class modulo $72^r$.
For $r=1$ the class is $11\bmod72$.

In particular, the block starts are $2\bmod3$. The interior valleys
are $1\bmod3$ by the formula for $A$. Each peak is $2\bmod3$ and
drops to $1\bmod3$. Thus the distances divisible by three come
**exactly** from the $h-1$ block starts other than the minimum.
Any two such starts dropping to one boundary have distances divisible
by $72^r$.

Read the cyclic list $z_i$ alone. On this list a value receives a
first drop precisely when it is smaller than the immediately
preceding entry. Indeed, a preceding smaller entry would already
have ended any earlier test that could drop there. A preceding
larger entry supplies a drop itself. At $m\ge256$, a block $D_j$
decreases its start for $1\le j\le5$ and increases it for $j\ge6$.
For this comparison use
$$
 D_5(z)=\frac{59049z+131405}{65536}<z,\qquad
                  \frac{(9/8)^6}{2}>1 .
$$
In particular a single block could not close at these heights.
Let $a=\#\{i:j_i\ge6\}$ count rising blocks. Exactly $h-a$
boundaries receive a matching drop, giving
$$
                    E=(h-1)-(h-a)=a-1.                       \tag{3}
$$

## 2. Why one rise cannot close over the integers

For the rest of the integer proof we may take $m\ge2^{17}$.
The checker verifies descent of each odd integer from 3 through
$2^{17}-1$. The cycle through 1 does not have the form (1).

Write $\alpha=\log_2 3$, $\rho=\log_2(9/8)=2\alpha-3$ and
$$
   \Lambda=N\ln2-s\ln3=\sum_{x\text{ odd}}\ln(1+1/(3x)).
$$
Taking logs of the odd step equations gives
$0<N/s-\alpha<1/(2m)$. The number of pairs beyond five per
block, counted with sign, is
$$
        p=n-5h=8s-5N>\frac{3s}{40}.                            \tag{4}
$$
If there is only one rise, it begins at $m$ and its length $j$
is at least $p+5$. Equation (2) forces $8^j\mid m+5$. Therefore
$$
                     m+5>2^{15+9s/40}.                       \tag{5}
$$

For completeness we check the small-period thresholds. The first
of the following inequalities uses $m\ge2^{17}$. Its two outer
fractions have determinant one, so $s\ge53+41=94$. Then (5)
gives $m>2^{35}$, allowing the second comparison and $s\ge971$.
$$
 \frac{84}{53}<\alpha<\frac Ns<\frac{65}{41},\qquad
 \frac{1054}{665}<\alpha<\frac Ns<\frac{485}{306}.
$$
Each denominator bound follows by expressing the denominator of
an intermediate fraction as a positive integer combination of
the two outer denominators. For $s\ge971$,
$2^{15+9s/40}>2s^{20}$. This holds at 971 and the left side
grows faster since $(972/971)^{20}<2^{9/40}$. Thus (5) contradicts
the [elementary bound](Drop-elementary-period.md) $m<s^{20}$.
By (3), at least two matching drops must meet at a destination.

### A quantitative version

Set $L=\log_2((m+5)/2^{15})>0$. Then
$$
 \boxed{\displaystyle
     E\ge \frac{\ln(1+\rho p/L)}{\ln(1+\rho/3)}-1 .}           \tag{6}
$$
Indeed, at a rising block beginning at $z$ put
$\ell=\log_2((z+5)/2^{15})$. Its excess $j-5$ is at most
$\ell/3$ by (2). Applying $D_5$ after the first $j-5$
copies of $110$ decreases the result. Thus $\ell$ increases
by at most $\rho(j-5)$, and by a factor at most $1+\rho/3$.
All other blocks lower $\ell$. Beginning at $m$ and summing
only the positive excesses gives
$$
    p\le\sum_{j_i\ge6}(j_i-5)
       \le\frac L3\sum_{t=0}^{a-1}(1+\rho/3)^t
       =\frac L\rho\big((1+\rho/3)^a-1\big).
$$
This proves (6). Since $L=O(\log s)$ by the period bound and
$p>3s/40$, the right side is at least a positive constant times
$\ln s$ for large $s$. It counts excess starts. The destinations
of those starts can coincide.

## 3. How much of the orbit can stay low?

The restricted pair alphabet also gives a size bound. Put
$$
               W=\sum_{x\text{ odd}}\frac m x.
$$
We claim
$$
       3m\Lambda<W<\frac{80}{3}m^{1/4},\qquad
                \Lambda<\frac{80}{9}m^{-3/4}.                \tag{7}
$$
The lower bound on $W$ uses $\ln(1+t)<t$.

### A binary description of each valley

Consider all valleys $v$ in one interval $[X,2X)$, $X=2^i m$
for an integer $i\ge0$. Starting there, record pairs until
the number $H$ of shortened bits just reaches or exceeds
$\log_2(X/8)$. If the word contains $k$ pairs of which $l$
are $1100$, then
$$
               H=3k+l<\log_2 X+1 .
$$
The stopping rule uses only the pair word. Its complete descriptions
are prefix-free. They also distinguish all the starts in this
interval. Indeed, after any common word the endpoint difference
is $9^k/2^H$ times the starting difference. Both endpoints are
valleys, hence $3\bmod8$ since every valley starts $110$.
Thus the starting difference is divisible by $8\cdot2^H\ge X$.
Two distinct starts in $[X,2X)$ cannot share a description.

If $v'$ is the endpoint, then
$$
 \log_2(v'/v)\le k(\rho+1/m)-l<0.17 k-l .
$$
Here the two odd steps in each pair contribute less than $1/m$
in total additive log correction. Since $v'\ge m$ and $v<2X$,
we have $l-0.17 k<i+1$.

Assign probability $16/25$ to $110$ and $9/25$ to $1100$,
independently for the purpose of counting descriptions. Put
$$
 A_0=\log_2(25/16),\quad B_0=\log_2(16/9),\quad
 \gamma=\frac{A_0+0.17B_0}{3.17}<\frac14 .
$$
The negative binary log of a description's probability is
$$
 A_0 k+B_0 l
   =\gamma H+(B_0-\gamma)(l-0.17 k)
   <\tfrac14\log_2 m+B_0(i+1).
$$
Since the descriptions are distinct and prefix-free, their
probabilities sum to at most one. Thus fewer than
$m^{1/4}(16/9)^{i+1}$ valleys lie in this interval. Each carries
weight at most $2^{-i}$, so
$$
        \sum_{\text{valleys }v}m/v
          <m^{1/4}\sum_{i\ge0}2^{-i}(16/9)^{i+1}
          =16m^{1/4}.
$$
The corresponding peak contributes less than two thirds the weight
of its valley. This proves (7) with no bound on the maximum.
As one consequence, using the [finite estimate](Cycle-product-band.md),
§3, $\Lambda>(\ln2)/(8230s)$ for $s\le2^{16384}$ gives
$m<(110000s)^{4/3}$ in that range.

### An independent lower bound on the number of matching starts

The same weights give $W<76a$, hence
$$
                   E>3m\Lambda/76-1 .                        \tag{8}
$$
The contribution of $v$ and $P(v)$ is below
$15(m/v-m/A(v))$, since $A(v)>(9/8)v$. Summing within each
block telescopes from $z_i$ to $2z_{i+1}$. Summing all blocks
gives $W<(15/2)\sum_i m/z_i$. Each decreasing block has ratio
at most $\lambda=(59049+131405/m)/65536$. Group each rise
start with the preceding consecutive descent starts back to
the previous rise. Their total weight is at most
$1/(1-\lambda)$ by summing backwards from the rise. Finally
$(15/2)/(1-\lambda)<76$ since $m\ge2^{17}$.

## 4. Excluding short periods and the test counts

Suppose $m\ge2^{71}$. By (7),
$\Lambda<(80/9)\,2^{-213/4}$. To bound $s$ use the two integer
vectors
$$
 \begin{aligned}
 (P,Q)&=(77722111891822,\ 457390679606425),\\
 (U,V)&=(82178334690465,\ 483615324366283).
 \end{aligned}
$$
For $F(a,b)=(3b+a)\ln2-2b\ln3$ we check
$$
 PV-QU=1,\qquad F(U,V)<0,\qquad
                F(P+U,Q+V)>(80/9)\,2^{-213/4}.
$$
Write $(h,n)=c(P,Q)+d(U,V)$ with integer $c,d$.
We have $F(h,n)=\Lambda>0$ and $n>0$, forcing $c\ge1$.
If $d\le1$ then $F(h,n)\ge F(P+U,Q+V)$, impossible.
Therefore
$$
      s=2n\ \ge\ 2(Q+2V)=2{,}849{,}242{,}656{,}677{,}982 .
$$
For the test counts $(S_0,N_0)=(72057431991,114208327604)$
the checker verifies
$$
  3\cdot2^{71}(N_0\ln2-S_0\ln3)>0.54174 S_0
                         >(80/3)2^{18}.
$$
Already at $m=2^{71}$ this violates (7). Increasing the
minimum or multiplying both counts by any positive integer only
strengthens the contradiction.

## 5. Why perfect pairing alone cannot force long repeated words

The proof in §2 used the absence of a shared factor three to
force a single long rise. It is natural to ask whether long
repetitions follow from pairing and large excursions alone.
The following comparison keeps the parity decisions and real
ordering but allows positive rationals with denominators coprime
to six, as in the [rational examples](Drop-rational-cycles.md).

**Comparison theorem.** There are perfectly paired rational cycles
of type (1) with $m$ arbitrarily large and largest odd value
$M>2^{s/11000}m$. In one turn of their cyclic bit words there is
no fortieth power of a nonempty word. The longest factor occurring
at two different starting positions has length $O(\log s)$. These
cycles do have many distances divisible by three at one landing
or another, as (3) predicts.

### Building the counts

Choose $g$ groups of 30 blocks each, every block either $D_5$
or $D_6$. In each group put three or four $D_5$ blocks. Put the
$g-d$ groups with three first, then the $d$ groups with four.
The counts are
$$
 h=30g,\qquad n=177g-d,\qquad
 h-n\rho=\rho(d-\theta g),\qquad \theta=177-30/\rho\in(0,1/2).
$$
Since $\rho$ is irrational, so is $\theta$. Choose integers $g,d$
with $0<d-\theta g\to0$ and $g\to\infty$ by the elementary
one-sided approximation in [§4 of the rational construction](Drop-rational-cycles.md).
Eventually $0<2d<g$.

The affine return has slope $2^{n\rho-h}<1$. Its unique positive
fixed point follows the prescribed parity path. At each odd
position the rotated fixed equation has odd numerator and
denominator $2^N-3^s$, coprime to six. The formal odd states are
therefore odd and their step equations force the exact halvings.
At every odd position the rotated affine offset is at least $1/8$
from the last odd step. Thus $m\ge1/(8(1-2^{n\rho-h}))$ tends
to infinity. The initial $g-d$ groups each have log slope
$177\rho-30>0.07$. Positivity of their offsets gives
$\log_2(M/m)>0.07g/2>s/11000$, since $s\le354g$.

### Limiting repetitions

Number the 30 positions of each group from 0. Place $D_5$ at
0 and 1, and place its optional fourth copy at 16. The third copy
goes at $5+2t_i+c_i$, with two bits for group $i$.

* Let $t_i$ be the parity of the sum of the binary digits of $i$.
  This sequence has no three consecutive copies of a nonempty
  word. Indeed $t_{2i}=t_i$ and $t_{2i+1}=1-t_i$. A cube with
  even period gives a smaller cube by taking alternate positions.
  An odd period would repeat an adjacent equal pair at opposite
  parities, impossible since equal pairs must start at odd indices.
  Such a pair exists in an odd cyclic period because binary digits
  cannot alternate around an odd cycle.
* Put $L=\lceil\log_2 g\rceil$. Take $c_i$ from the first $g$
  bits of a binary de Bruijn cycle of order $L$, so all length-$L$
  windows within that linear segment are distinct. For existence,
  use binary words of length $L-1$ as vertices and length-$L$
  words as edges from prefix to suffix. Every vertex has two edges
  in and out, and appending the target digits gives connectivity.
  An Euler circuit reads every length-$L$ word once.

Group boundaries are detectable from the shortened bits. The
double zero ends a block, and two consecutive $D_5$ blocks occur
only at group starts. The marker $00D_5D_5$ begins two bits before
each group. Its length is 34 and group lengths are 558 or 561.
Every interval of 600 consecutive bits contains a full marker.

Two equal cyclic factors of length $600(3L+1)$ would therefore
align a marker and at least $3L$ complete groups. Their $c_i$ bits
would agree over $3L$ groups at distinct cyclic starts. For large
$g$ each of the two stretches crosses the cyclic cut at most once.
Cutting at both possible seams leaves at most three pieces. One
has length at least $L$, contradicting the distinct linear windows.
This proves the stated repeat bound and also shows the constructed
period is least for large $g$.

Finally, suppose one cyclic turn contains $W^{40}$ with $|W|=q>0$.
The overlap of length $39q$ between copies shifted by $q$ contains
a full double zero, because these begin at gaps of 16 or 19 bits.
Hence $q\ge16$. Now $39q\ge600$, so the overlap contains a full
group marker, forcing $q\ge558$. Starting just after the initial
double zero of a marker in the first 600 bits, one can read at
least 37 identical stretches of length $q$, each from group boundary
to group boundary. Indeed the marker repeats at steps of $q$ and
$600+37q<40q$. Decoding gives 37 copies of a nonempty group word.
At most one cyclic cut can interrupt this run, leaving at least
three consecutive copies in the linear $t_i$ sequence. This is
impossible.

## Reproduction

Run from the project root with Python 3.10 or later and assertions
enabled. Only the standard library is needed.

~~~bash
python3 experiments/drop_paired_excursions.py
~~~

The checker verifies all numerical inequalities by integer or
rational arithmetic. For $\ln x$ it takes 80 terms of the series
$2\sum_{j\ge0}v^{2j+1}/(2j+1)$, $v=(x-1)/(x+1)$, bounding the
remainder by $2v^{161}/(161(1-v^2))$. It recomputes actual first
drops for three small rational cycles and checks a 31-group
illustration with $d=14$, $s=10946$, $N=17349$ and
$\lfloor m\rfloor=4147657$.
