# A binary separation test for imperfect repetitions

[Exact checks](../experiments/drop_imperfect_repetitions.py) ·
[Exact copies](Cycle-self-overlap.md) ·
[The recursive family](Drop-incompatibility.md) ·
[Pairwise spacing tests](Drop-free-excursions.md)

A long repeated block forces a large power of two into a difference
of starting values. What survives when copies change? We give two
conditions that still force separation, even when individual blocks
rise arbitrarily high in their interiors.

* **Two choices at each position.** Take any two parity words with
  the same counts and expanding slope. Arrange $r$ choices in any
  order. An integer linear combination of boundary values propagates
  through about $\sqrt{2r}$ blocks as if their bits agreed. This can
  greatly exceed the length of the longest repeated string of choices.
* **A moving edit.** Exchange one adjacent $10$ for $01$ at a
  different place in each copy, with a regular advance in the position
  and in the number of preceding ones. Under the slope condition in
  §3 the separation lasts for $r-2$ blocks. All $r$ words can be
  different.

**Application.** In every return $R_j$ of the
[simultaneous avoidance family](Drop-overlap-avoidance.md#5-a-rational-family-avoiding-both-primes),
replace the repeated interior copies by **any two words** of the
same counts as the original copies, independently at every position.
No such modified return closes on positive integers. The same
conclusion holds for the moving edits. The opening need not be at
the minimum. Changing the words need not preserve the earlier
prime avoidance properties.

## 1. Separating a list of boundaries

A bit 1 sends an odd input to $(3x+1)/2$ and a bit 0 halves an
even input. Throughout, $r$ consecutive blocks have $k$ bits and
$d$ ones **each**. Put
$$
 U=2^k,\quad V=3^d,\quad V>U,\qquad
 Ux_{i+1}=Vx_i+C_i,\quad 0\le i<r.
$$
Here $x_0,\ldots,x_r$ are positive boundary values and $C_i>0$
are the affine constants. For a word with ones at zero-based
positions $t_j$, $0\le j<d$, its constant is
$\sum_j2^{t_j}3^{d-1-j}$. Let $h$ be any common denominator of
the boundaries and $W=x_r-x_0$. They increase strictly because
$V>U$. For an integer orbit take $h=1$.

Suppose integers $w_i$ on the windows $0\le i\le r-L$ satisfy
$$
 \sum_i w_i=0,\qquad \sum_i w_i C_{i+j}=0\quad(0\le j<L),
 \qquad Z_0=\sum_i w_i x_i\ne0 .
$$
Then $Z_j=\sum_i w_i x_{i+j}$ obeys $UZ_{j+1}=VZ_j$ for $j<L$.
Since $U,V$ are coprime,
$$
 U^L\mid hZ_0,\qquad V^L\mid hZ_L,\qquad
 \boxed{hW\ge \frac{2V^L}{\sum_i |w_i|}.}                    \tag{1}
$$
The last bound follows by centering the $x_{i+L}$ at the midpoint
of the range. With two equal windows the weights $1,-1$ suffice.
We now construct weights without requiring equal windows.

## 2. Arbitrary switching

**Theorem.** Suppose the constants take at most two positive
values. For each $L\ge1$ with $(L+1)(L+2)/2\le r$, there is
an integer $1\le q\le L+1$ such that
$$
 \boxed{hW\ \ge\ \frac{2^q V^L}{(q+1)q^{q/2}}.}               \tag{2}
$$

More generally write $C_i=C_*+g e_i$ where $e_i$ are integers
in $[0,H]$, $H\ge1$, taking at most $M$ values. If
$\binom{L+M}{M}\le r$, the lower bound in (2) holds with an
extra factor $H^{q-1}$ in the denominator. In the two-choice
case the constants can always be normalized to $e_i\in\{0,1\}$.
This includes inserting the same short string at either of two
locations in a longer word, provided the two resulting blocks
have the stated expanding slope.

### Why a nonzero combination exists

Form a matrix with rows
$$
                  (1,e_i,\ldots,e_{i+L-1}),\qquad 0\le i\le r-L.
$$
We claim that appending the column of $x_i$ increases its rank.
Otherwise for some $l\le L$ we have
$$
 x_i=a+\sum_{j=0}^{l-1} b_j e_{i+j}\qquad (0\le i\le r-L),
 \qquad b_{l-1}\ne0.
$$
A constant expression is impossible since the boundaries increase.
Substitute this expression at $i$ and $i+1$ in the block equation
for $0\le i<r-L$. The term $U b_{l-1} e_{i+l}$ has nonzero
coefficient. Thus $e_{i+l}$ is an affine function of
$e_i,\ldots,e_{i+l-1}$ with coefficients independent of $i$.

Extend that recurrence indefinitely from its first $l$ entries.
It agrees with the original list through index $r-L+l-1$.
It must stay in the original finite alphabet $\mathcal A$.
To see this, form the vector of all monomials of degree at most
$M$ in $e_i,\ldots,e_{i+l-1}$, including the constant monomial.
It evolves by a fixed linear map because the recurrence is affine.
Its dimension is $D=\binom{l+M}{M}$. The expression
$$
                        \prod_{v\in\mathcal A}(e_i-v)
$$
is a linear functional of that vector. By the characteristic
polynomial it obeys a homogeneous recurrence of order at most $D$.
Its first $r-L+l$ entries are zero, and this is at least $D$ since
$\binom{u+M}{M}$ increases by at least one per unit of $u$.
It therefore stays zero forever.

Now define all future $x_i$ by the same affine expression.
They are bounded since the extended letters take only finitely
many values. Yet they still obey the block equation, starting
at $x_0>0$ with $V/U>1$ and positive constants from the original
alphabet. They must grow without bound. This contradiction proves
the rank claim.

### The size of the weights

Let $q$ be the rank before the extra column is appended. Choose
$q$ independent columns including the constant one. With the
$x_i$ column appended, take a nonsingular minor of order $q+1$.
The signed cofactors of that last column, extended by zero on
unused rows, give weights as in §1. They annihilate all original
columns because the selected ones span them. Their combination
of the $x_i$ is nonzero by the chosen determinant.

In each cofactor matrix replace each nonconstant column $v$ by
$2v/H-\mathbf1$. All entries are now bounded by 1 in absolute
value. Hadamard's inequality gives
$|w_i|\le q^{q/2}(H/2)^{q-1}$. Substitution in (1) proves the
general bound and hence (2).

### A convenient consequence for small total gain

Take two choices, $r\ge3$, $d\ge2$ and $(V/U)^r<2$.
Then for the largest permitted $L$ in (2),
$$
                        hW>V^{(2L-1)/3}.                        \tag{3}
$$
Indeed $V\ge U+1$ gives $1+r/U\le(V/U)^r<2$, so $r<U<V$.
Therefore $q^2\le(L+1)^2<2r<2V$ and $q<V^{2/3}$ since $V>8$.
Use $(q+1)\le2^q$ in (2), then $L-q/3\ge(2L-1)/3$.

For a segment in an integer cycle this also bounds how far above
the minimum the segment must begin. Let $m$ be the minimum and
$a$ the number of odd inputs from it up to the start of the segment,
excluding that start. Then
$$
 V^{(2L-1)/3} < W
 < 2\left((m+1)(3/2)^a+r(3/2)^d\right).                       \tag{4}
$$
In fact $x_0+1\le(m+1)(3/2)^a$ and every $C_i/U$ is at most
$(3/2)^d-1$, by placing the ones as late as possible. Iterating
the block equation proves (4). There is no condition on the rest
of the period here.

## 3. Moving an adjacent swap across the copies

Start with a common word of $k$ bits and $d$ ones, with constant
$C_*$. In copy $i$, change a $10$ beginning at position $t+ia$
to $01$. Suppose the number of ones preceding that position in
the common word is $j+ib$, where $a,b$ are positive integers
and $2^a<3^b$. All swaps must be available in the template.
Each copy changes just its own designated pair. Then
$$
 C_i=C_*+2^t3^{d-1-j}(2^a/3^b)^i .
$$
Indeed only one term of the offset changes, and it doubles.

Set $\lambda=2^a/3^b$ and $\delta_i=x_{i+1}-x_i$. The integers
after scaling by $h$ that replace the pairwise difference are
$$
 Z_i=3^b\delta_{i+1}-2^a\delta_i,\qquad 0\le i\le r-2.
$$
The geometric part of $C_i$ cancels in
$$
 \delta_{i+1}-\lambda\delta_i
   =(V/U-1)(x_{i+1}-\lambda x_i)+(1-\lambda)C_*/U>0.
$$
Since $U(x_{i+2}-\lambda x_{i+1})=
V(x_{i+1}-\lambda x_i)+(1-\lambda)C_*$, taking differences
gives $UZ_{i+1}=VZ_i$. In particular for $r\ge3$
$$
 U^{r-2}\mid hZ_0,\qquad V^{r-2}\mid hZ_{r-2},\qquad
                  \boxed{hW>3^{(r-2)d-b}.}                     \tag{5}
$$
Here $0< Z_{r-2}<3^b W$. The bound can be close to the bit
length of the whole segment while every copy differs.

## 4. Closing the return with arbitrary excursions

Consider a whole proposed period of the form
$$
             11\ A_0 A_1\cdots A_{r-1}\ 11000
$$
in shortened parity bits, where the $A_i$ have the common counts
$d,k$ of §1. When the first interior bit is 1, the exterior
exponent lists are $(1,1)$ and $(1,4)$.
Assume $T=2^N-3^s>0$, with $s=4+rd$, $N=7+rk$.
As in the [return equation](Drop-return-cost.md), this word
always closes on positive rationals. At the start of each
block the prescribed interpretation as an odd boundary requires
that its first bit be 1. The proof below also permits blocks
beginning at even states. All states have a common reduced
denominator $h$ since $T$ is coprime to six.

**Exclusion.** Suppose $d\ge64$ and $r\ge33$, or
$(d,k,r)=(12,19,33)$. Assume either

1. the $A_i$ are arbitrary choices of at most two words, or
2. the $A_i$ are the moving edits of §3.

Then $h>1$. In the second case $\log_2 h>4N/5$.

**Proof.** Let $X$ be the value at the opening, and let $m$ be
the actual minimum. The exterior equations force
$$
 x_0=\frac{9X+5}{4},\qquad x_r=\frac{32X-5}{9}.
$$
The positive offsets and the two exterior counts imply
$$
 W<x_0,\qquad (V/U)^r<128/81<2 .
$$
If $X=m$, then $W<2m$. Otherwise the minimum lies somewhere
inside the $r$ blocks. Indeed the opening increases and the
closing states after its first step are all above $X$ until
the final return. From the minimum to the end of its block
there are at most $d$ odd inputs, so that endpoint plus 1 is at
most $(m+1)(3/2)^d$. The boundary list increases. In either case
$$
                        W<(m+1)(3/2)^d.                         \tag{6}
$$

We use $m<s^{20}$ from the
[elementary period estimate](Drop-elementary-period.md).
The proof there uses the positive log product and integer period
counts, so applies to the rational cycle as well. If the word has
a shorter period, apply the estimate to its counts, or directly
to the displayed counts in the log product.

For two choices take $L$ as in §2. Then $L\ge6$ and
$r<\binom{L+3}{2}<2^L$. The last inequality holds at 6 and the
ratio of successive binomial coefficients is less than 2.
We have $s\le d\,2^L$. From (3), (6) and $\log_2 3>3/2$,
$$
 \log_2 h>d(L-3/2)-1-20(\log_2 d+L)>0
      \qquad(d\ge64,\ L\ge6).
$$
Check $(d,L)=(64,6)$ first. Each increment in $d$ increases
$20\log_2 d$ by less than one since $65^{20}<2\cdot64^{20}$.
Increasing $L$ increases the lower bound as well.

For the moving swap, (5), (6) and $b\le d$ give
$$
 \log_2 h>(r-3)d\log_2 3-d-1-20\log_2 s .
$$
Since $N<7+rd\log_2 3$, the desired estimate follows from
$$
 (3r/10-5.5)d>7+20\log_2(4+rd).
$$
This holds at $d=64,r=33$ using $4+64\cdot33<2^{12}$.
The right side grows by less than one for either unit increment,
by $65^{20}<2\cdot64^{20}$ and $34^{20}<2\cdot33^{20}$.

For the first small return, $s=400,N=634$. Its log product gives
$$
 m<\frac{400}{3\ln(2^{634}/3^{400})}
 \le\frac{400}{3(1-3^{400}/2^{634})}<2^{14}.
$$
Use $1+14$ instead of $1+20\log_2 s$ in the same inequalities.
This proves the exclusion.

In the recursive family the first interior has $d=12,k=19,r=33$.
All later interiors have $d\ge412$ and $r\ge33$. Thus the two-choice
conclusion applies at every level. The moving edit requires enough
distinct sites in the template. The argument gives no exclusion
for arbitrary lists of distinct words.

## 5. Two examples with the counts of the second return

Use $d=412,k=653,r=145$, so $s=59{,}744$ and $N=94{,}692$.

**Two choices.** Start with the template
$$
           A=11\left(11(110)^4\,11000\right)^{34}11000 .
$$
For $B$, exchange the first $10$ in $A$ for $01$. Choose copies
using 145 bits of a binary de Bruijn sequence of order eight,
generated in the checker. No aligned list of eight consecutive
choices repeats. Formula (2) still uses $L=15$. The exact denominator
is $(2^{94692}-3^{59744})/5$, which has 94,678 bits.

**Moving edit.** Take the template $(110)^{145}1^{122}0^{96}$.
In each copy exchange the $10$ from a different successive $110$,
so $a=3$, $b=2$ and $\lambda=8/9$. All 145 copies differ.
The exact denominator has 94,681 bits. The long run of ones also
produces a state more than $(3/2)^{122}$ times its starting value.

### Reproduction

From the project root run

~~~bash
python3 experiments/drop_imperfect_repetitions.py
~~~

The checker verifies the rank increase for 67,233 short affine
schedules, tests the integer combinations on a subset and verifies
the two large returns by integer arithmetic. The estimates apply
to the stated structural classes and leave general cycle closure open.
