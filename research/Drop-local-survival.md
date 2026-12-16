# A unique minimum can survive arbitrarily many more exterior levels

[The middle interval](Drop-middle-interval.md) ·
[Two-end congruences](Drop-spine-crt.md)

Consider the **necessary tests** in the single-line case.
The proposed total counts $s=2q$, $N=3q+n$ are free, with
$g=\log_2(9/8)$, $\delta=n-qg>0$ and $z=2^{-\delta}$.
At depth $j$ set
$$
 Q_j=\lfloor j/g\rfloor,\qquad b_j=Q_j-Q_{j-1}-2\in\{3,4\}.
$$
Use $O=11$, $A=110$, $Z=11000$. Remove a left piece
$O A^{p_j}$ and a right piece $A^{b_j-p_j}Z$ at each level,
where $p_j$ is either one or two. The right pieces compose
in reverse level order.

**Proposition.** For every sufficiently large $J$, set
$D=J+\lfloor J/14\rfloor$. Choose the $D$ placements
arbitrarily and any open interval $U\subset(5/9,K)$, where
$K=5-4(8/9)^5$. There is an integer $m$ and infinitely many
pairs $(n,q)$ with the following properties.

* All exterior congruences hold through level $D$, including
  the opening $O$ and closing bit string $1000$ of the next
  block. The integer $m$ tends to infinity with $J$ and
  $m\delta<5$.
* The relaxed middle-interval test passes at every level
  $1\le j\le D$. At each $J\le j\le D$ it has just one
  possible minimum, always the same $m$. At the deepest level
  the required normalized offset belongs to $U$.
* Each exposed inner block has starting and ending values
  $u_j,y_j$ satisfying $u_j<y_j<(9/8)u_j$.

This gives an unbounded number of additional levels after
uniqueness. A new CRT modulus may still be smaller than $m$
during those levels. Therefore these extra levels need not
be zero digits in the lift recurrence.

## Proof

Write $L_j,R_j$ for the full exposed left and right words.
For their slopes $a_j,c_j$, write $u_j=L_j(m)$,
$y_j=R_j^{-1}(m)$ and set
$$
 M_j=2^{|L_j|}3^{\#1(R_j)},\qquad
 a_j M_j=9^{Q_j},\qquad
 a_j c_j=2^{-h_j},\qquad h_j=j-Q_jg .
$$
Here $\#1$ counts ones. At $j=0$ both words are empty.
Take $m$ in $[12M_D,24M_D)$ in the CRT class for the exterior
through $D$ and the extra opening and closing. The latter
multiply the modulus by $4\cdot3=12$. Hence $u_D$ is odd
and $y_D$ is a unit modulo three. At each earlier level
the integral forward and backward states are also fixed.

For a proposed $z$ the missing normalized offset at cut $j$ is
$$
                 B_j(z)=\frac{a_j c_j y_j}{z}-u_j .
$$
Indeed the missing slope must be $z/(a_j c_j)$.
The deepest expression increases continuously with $\delta$.
At $\delta=0$ it is negative: $u_D>a_D m$ and
$c_D y_D<m$ by the two strictly positive intercepts.
As $\delta$ increases it tends to infinity. Choose it initially
so that $B_D\in U$.

For the removed pieces at level $j$, denote the left and right
slopes by $l_j,r_j$, and their normalized offsets by $P_j,T_j$.
Composition of affine maps gives
$$
 B_{j-1}=P_j+l_j^{-1}B_j+
                \frac{T_j}{l_j\,2^{h_j-\delta}}.              \tag{1}
$$
We first verify that the chosen $\delta$ is small without
assuming any slope estimate on the missing block. Multiplying
by $z$ gives
$$
 z B_{j-1}= zP_j+l_j^{-1}zB_j+\frac{T_j}{l_j\,2^{h_j}}
            < 5K/9+(4/9)zB_j .
$$
Indeed $P_j+T_j/l_j$ is the bare normalized offset, at most
$5K/9$ by [the 15-word calculation](Drop-middle-interval.md#2-uniform-bounds-for-the-unknown-part),
and $l_j>9/4$. Thus $zB_j<K$ at every cut. The lower
bound $B_j>5/9$ follows from (1) because the first two bits
of each left piece already contribute $5/9$.

At the empty cut $zB_0=(1-z)m$. In particular
$$
          \frac{5z}9<(1-z)m<K .
$$
Thus $\delta=O(1/m)$ and $m\delta<5$ for sufficiently large
$J$, since $K/\ln 2<5$. The
[two-sided estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
applied to $j-Q_jg$ and $(Q_j+1)g-j$ gives
$\min(h_j,g-h_j)\gg D^{-40}$ throughout $1\le j\le D$.
The number $m$ grows exponentially with $D$. Consequently
$$
          \frac{y_j}{u_j}=2^{h_j-\delta}(1+B_j/u_j)
                       \quad\text{lies in }(1,9/8)
$$
since $u_j\ge m$, $B_j<K/z$ and $\delta=O(1/m)$.

All these strict inequalities hold on an open interval of
positive $\delta$. Irrational rotation gives infinitely many
$\delta=n-qg$ there with arbitrarily large $q$. We can
take $n>D$ and the unexposed counts arbitrarily large.
In particular $Q_n=q$ and the remaining $b_j$ from the
same floor sequence are also 3 or 4. At every cut the formal
missing numerator $2^k y_j-3^d u_j$ for the required $k$
bits and $d$ ones is integral and prime to six, by the next
opening and closing bits.

Finally the spacing at $J$ is
$$
 9^{Q_J}(1-z)>
 \frac{5z}{216}\frac{a_JM_J}{M_D}
 \ge\frac{5z}{216}\frac{(81/32)^J}{209952^{\lfloor J/14\rfloor}}.
$$
A level has $l_j\ge81/32$ and contributes
$2^{2+3p_j}3^{2+2(b_j-p_j)}\le209952$ to the modulus.
Since $(81/32)^{14}>209952$, the spacing tends to infinity
and only increases at deeper cuts. It exceeds the length
$K-5z/9$ of the allowed interval. This proves uniqueness and
the proposition.

The proof tunes the total counts to an exterior. It does not
put a word of the exact missing counts and offset between
$u_D$ and $y_D$. That discrete interpolation problem remains.

## Two consecutive zero lift digits

The [exact certificate](../experiments/drop_local_survival.py)
uses all allowed orders at eleven levels. In the zero-based
ordering of `maps` from the
[middle-interval checker](../experiments/drop_middle_interval.py),
the choices from outside to inside are
$$
                   4,1,2,9,0,1,2,7,0,4,9 .
$$
There are three simple children at levels 1 and 9, four
elsewhere. For clarity, indices $2p$ put $p$ simple children
before the complex child and $S$ last. Indices $2p+1$ for
$p<b_j$ move $S$ before the final simple child. The remaining
index $2b_j+1$ places $S$ just before the complex child,
after all the simple children.

The same 152-bit integer
$$
              m=2996505779403352019522705636354804176391274607
$$
is the least positive representative after **nine, ten and
eleven** levels. This holds whether we read just those levels
or also read the next opening $O$ and closing $1000$ as in
[the lift recurrence](Drop-spine-crt.md#3-the-two-residue-constraints).
Thus the next two lift digits after depth nine are both zero
under either convention.

For this exterior write $T=a_{11}c_{11}y_{11}$. Require
$$
          \frac{T}{u_{11}+1.55}<z<\frac{T}{u_{11}+1.46}.
$$
The interval has width strictly between $2^{-172}$ and
$2^{-171}$. Throughout it $1.46<B_{11}<1.55$, $m\delta<5$,
and all eleven relaxed interval tests pass. The spacing at
depth nine exceeds 30771. These facts follow by testing both
rational endpoints, since the spacing and $zB_j$ are affine
in $z$. There are infinitely many actual choices of $q,n$
giving $z=2^{qg-n}$ in this open interval by irrational
rotation.

**The very next parity bit excludes this example.** The inner start
at depth eleven is
$$
 u_{11}=373592559848704529868450585553463538874287278613707 .
$$
Its first three actual bits are $110$. A complex block must begin
with $11$ and then a child whose first bit is $1$. Thus this
specific representative passes the interval and both congruence
conventions but cannot continue as the required complex block.
The distinction is between surviving the tests up to a cut and
having a legal interior.

Run `python3 experiments/drop_local_survival.py` from the
project root to check the finite certificate.
