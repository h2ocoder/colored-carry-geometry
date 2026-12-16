# Does an extreme excursion force enough repetition?

[Exact example](../experiments/drop_spine_spacing.py) ·
[Earlier overlap obstruction](Drop-incompatibility.md) ·
[Separation with changing blocks](Drop-imperfect-repetitions.md)

Two starts sharing the next $u$ parity bits in an integer Collatz
orbit differ by a multiple of $2^u$. If they also have a common
past with $v$ odd steps, the difference is a multiple of $3^v$.
A contradiction follows if they are distinct and closer than
$2^u3^v$. The question is whether an orbit spending almost all
its time far above its minimum must contain such a pair.

**Height and the first-drop conditions alone are insufficient.**
We construct positive rational returns with exactly those features.
Even when we use *all* factors of 2 and 3 in each difference, every
pair passes the size test. These returns fail integer closure.
The distinction matters because genuine integer cycles could obey
further restrictions that force a contradiction.

The [prime calculation](Drop-spine-primes.md) pushes the example
further. There are infinitely many rational cycles with exponential
peak height and the spacing bound (1) below, on which no two
distances to a common first-drop landing share **any** of the
primes $2,3,5,7,11$. These use a wider choice of placements than
the binary choices used to prove the theorem in §2.

There is also a positive result. In the [changing-block proof](Drop-imperfect-repetitions.md)
several starts can supply a separation even if no two have the
required identical blocks. In particular the old 33 interior copies
can switch independently between any two templates with the original
counts. No such return is integral. Section 6 lists the other cases.

## 1. A finite return and its closest call

![A 237-bit match high on the descent and a tighter 21-bit pair near the minimum](drop-spine-spacing.png)

[Figure code](../experiments/drop_spine_figure.py)

Use one shortened step $T(x)=(3x+1)/2$ for odd inputs (bit 1)
and $T(x)=x/2$ for even inputs (bit 0). A rational with denominator
coprime to six has well-defined residues at both primes. For distinct
values define
$$
 P(x,y)=2^{v_2(x-y)}3^{v_3(x-y)},\qquad
 Q(x,y)=\frac{|x-y|}{P(x,y)} .
$$
The bit rule for two equal futures follows by subtracting their
affine equations, whose numerator slope is odd. Subtracting the
equations for identical past words similarly supplies the powers
of three. Thus $P$ covers both of those tests, even when the
actual valuations are larger. Every distinct pair of integers
has $Q\ge1$. A rational pair can satisfy this inequality without
having an integral difference.

The [checker](../experiments/drop_spine_spacing.py) specifies a word
by a list of choices in the construction below. It verifies the
following with integer arithmetic.

| Quantity | Value |
|---|---:|
| Shortened steps $N$ | 23,673 |
| Odd inputs $s$ | 14,936 |
| Minimum $m$ | $34320<m<34321$ |
| Peak divided by minimum | between $2^{1816}$ and $2^{1817}$ |
| Odd inputs above $10m$ | 14,919 |
| Odd inputs above $32m$ | 14,908 |
| Landings with one, five, six odd starts respectively | 7,468 · 147 · 1,122 |
| Distinct unordered pairs, including even states | 280,193,628 |
| Smallest $Q$ | between 1.02959 and 1.02960 |
| Reduced denominator | $2^{23673}-3^{14936}$, a 23,660-bit integer |

At each shared landing all distances from the odd starts are
odd and just one is divisible by three. The closest call in
the size test is at positions 8 and 32, indexed from zero at
the minimum. The two starts share exactly 21 future bits.
$$
  P=2^{21}=2{,}097{,}152,\qquad
  2{,}159{,}210 < x_{32}-x_8 < 2{,}159{,}211 .
$$
They separate by about 3% more than the amount needed to
pass. The nonintegral gap itself rules out integer closure.

For comparison, the **longest** common future is 237 bits,
attained at positions 12,620 and 13,682. There $P=3\cdot2^{237}$
but the gap exceeds $2^{1336}$. To find the longest match, sort
the numerators by the binary digits from least significant upward
and compare adjacent entries. Indeed the number of common parity
bits is exactly the binary valuation of the difference, since
each common step removes one factor of two and the first
different bit corresponds to opposite parities. Multiplication
by a common odd denominator preserves this valuation.

**How the check covers all pairs.** Store the states as numerators
over one denominator prime to six. The residues of those numerators
are all distinct modulo $2^{300}$ and also modulo $3^{200}$.
These two caps suffice to recover each valuation. For $Q<2$ one
of $p=2,3$ must satisfy $|x-y|<2p^{2v_p(x-y)}$. Group the
exponents into ranges $[a,a+w)$ of width 8 at two or 5 at three.
A candidate pair in that range agrees modulo $p^a$ and has
distance less than $2p^{2(a+w)}$. Sort on the real line and
search within this distance in each residue class. Values with
no neighbor within the distance can be discarded beforehand.
Only 5,373 pairs need both valuations evaluated. The smallest
ratio found is below 2, so the screening proves the global minimum.

## 2. An infinite family with a single line of nested blocks

**Theorem.** For infinitely many $s$ there are exponentially many
distinct positive rational cycles of least odd period $s$ with
the following properties.

* The minimum $m$ is $\gg s$. The peak exceeds $2^{cs}m$ for
  an absolute $c>0$. At most $O(1+\log R)$ states are at most
  $Rm$ for every $R\ge1$, uniformly in $s$ and $R$.
* From each odd start except the minimum, stop at the first
  strictly smaller visit. Each shared landing receives five or
  six such starts. All incoming distances there are odd and
  exactly one is divisible by three.
* Every distinct pair satisfies
  $$
                \boxed{|x-y|\ \ge\ \sqrt{s}\,P(x,y).}           \tag{1}
  $$
  No two positions share more than $O(\log s)$ future bits.
* The common reduced denominator $h$ satisfies
  $\log_2 h=N-O(\sqrt{N\log N})$, where $N$ is the number
  of shortened steps.

The theorem is asymptotic. Section 1 checks $Q>1$ for a particular
smaller example, without claiming the factor $\sqrt{s}$ there.

Write $\alpha=\log_2 3$ and $g=2\alpha-3=\log_2(9/8)$, so
$1/6<g<1/5$. Take arbitrarily large upper continued fraction
convergents $n/q$ of $g$. We use
$$
 0<\delta=n-qg<1/q,\qquad
 \|l g\|>\delta\quad (1\le l<q),
$$
where the norm denotes distance to the nearest integer. Indeed
the convergents alternate about the irrational $g$. Consecutive
numerator-denominator vectors form a lattice basis of determinant
$\pm1$. The error bound follows by bounding the distance to $g$
by the distance to the next convergent. To represent a positive
denominator less than $q$ using the current and next vectors requires
nonzero coefficients of opposite sign. Their errors then add in
absolute value, proving the second assertion.

Set $q_0=0$, $q_i=\lceil i/g\rceil$ for $1\le i<n$, $q_n=q$
and $b_i=q_i-q_{i-1}-2$. Each $b_i$ is 3 or 4, with $b_1=4$.
For the last step use $q-q_{n-1}=\lfloor(1-\delta)/g\rfloor=5$
for large $q$. Use three tokens
$$
              O=11,\qquad A=110,\qquad Z=11000 .
$$
Each consists of two odd steps with halving counts $(1,e)$
for $e=1,2,4$ respectively. Its affine map is
$F_e(x)=(9x+5)/2^{1+e}$. Starting at the innermost level, set
$$
 V_1=O A^4 Z,\qquad
 V_i=O A^{p_i}\,V_{i-1}\, A^{b_i-p_i} Z\quad (2\le i\le n).
                                                               \tag{2}
$$
The geometry works with $0\le p_i\le b_i$. For the asymptotic
theorem we use only $p_i\in\{1,2\}$. The finite example uses the
wider range on its outermost levels.

There are $q_i$ tokens in $V_i$ with $2q_i$ odd steps and
$3q_i+i$ bits. For the whole word, $s=2q$, $N=3q+n$, and
$D=2^N-3^s>0$. Composition gives the unique positive fixed point
$C/D$, with $C$ the affine numerator offset of the word. Starting
at any rotation gives the corresponding state with the same raw
denominator. Indeed the rotated fixed points follow each other by
the assigned maps, and $D$ is coprime to six. The offset is odd
precisely at an initial bit 1, so this is a genuine rational orbit.
Every state is a unit at three, by propagation from the last odd
step.

## 3. The geometry and the first drops

Over the full cycle the positive corrections
$\log_2(1+1/(3x))$ at odd inputs sum to $\delta$ by telescoping.
The minimum is odd, so
$\log_2(1+1/(3m))\le\delta<1/q$ and $m\gg s$.
For $i<n$, the log slope of $V_i$ satisfies
$$
           0<q_i g-i<g-\delta .
$$
For the upper bound use $i-(q_i-1)g>\delta$ from the convergent
property. Adding the corrections shows that every proper $V_i$
carries its start $u$ to an endpoint $y$ with
$u<y<(9/8)u$. At the outermost level $y=u$.

At one level the children are the $A$ tokens and the nested
$V_{i-1}$ if present. Every child increases between boundaries.
Writing the consecutive boundaries as $z_0,\ldots,z_t$, we have
$$
 2y<z_0=\frac{9u+5}{4}<\cdots<z_t=\frac{32y-5}{9}<4y .
$$
The closing token visits, after $z_t$,
$$
      w=(3z_t+1)/2,\quad 8y,\quad 4y,\quad 2y,\quad y,
      \qquad 4y<w<8y .
$$
These inequalities prove by induction that every interior visit
of a block exceeds its own start. For $A$ this follows immediately
from its three steps. Thus the outer start is the unique minimum
in one turn and the period is least.

The opening intermediate odd start $T(u)$ first drops to $y$,
since $y<T(u)<2y$. The start $w$ first drops to $4y$.
All the $z_j$ first drop to $2y$. An $A$ child's intermediate
odd start first drops to its endpoint. Recursing accounts for
every odd start except the minimum, with each child start counted
at its parent. The single landings just described are distinct
occurrences and the number of $z_j$ is five or six. Modulo three,
$2y\equiv-1$ and $z_0\equiv-1$, while $z_j\equiv1$ for $j>0$,
by the incoming halving counts. This proves the landing claim.

Number the levels by depth $j$ from the outside, so $u_0=m$.
Put $\rho=9/4$. Each nesting has $u_{j+1}>\rho u_j$.
Assign the states before each bit to its own level in (2).
Each level has a bounded number of states on the two sides
of the inner block, all between $u_j$ and $16u_j$ by the
boundary and closing formulas. This gives the stated low-visit
count and peak bound since $n\sim gs/2$.

## 4. Bounding simultaneous coincidences

Choose the $p_i$ independently and uniformly from $\{1,2\}$.
Read the word as a circle of $2n-1$ blocks, in this order
$$
 L_n,\ldots,L_2,\ V_1,\ R_2,\ldots,R_n,\qquad
 L_i=O A^{p_i},\qquad R_i=A^{b_i-p_i}Z .
$$
Reflection $\sigma$ fixing the central block $V_1$ exchanges the
two copies of each random choice. Every block has between 5 and
19 bits and between 4 and 12 ones. A possible position is
specified by its block index and an offset from 0 to 18. Reveal
the choice there to decide if it exists.

**Decoding.** At a known position, with its own block revealed,
$19(v+2)$ binary digits of the value determine the next $v$
whole blocks. The same number of ternary digits determine the
preceding $v$ whole blocks.

For the future, each parity and shortened step consumes one
binary digit. For the past, first invert the known prefix of
the current block. Inverting a 1 costs one ternary digit and
inverting a 0 costs none. At a token boundary the residue
modulo nine of the state is $5/2^{1+e}$. The three values for
$e=1,2,4$ are distinct. We can read the preceding token and
invert it at a cost of two ternary digits. In either direction
the known index tells us which type of block we expect. The
runs of $A$ between $O$ markers on the left and between $Z$
markers on the right can be delimited with at most one extra
block of lookahead. The center is fixed. For forward token
decoding the next 1 also marks the end of the last zero run,
and all blocks begin with 1. These costs fit the digit budget.

Conversely, revealing the current block and $8v$ whole neighboring
blocks in the decoding direction determines at least $30v$ digits
of the current value at the corresponding prime. This follows
from the common future or past divisibility and the lower bounds
on block counts.

**Pair estimate.** For distinct possible positions $i,j$, a prime
$p\in\{2,3\}$ and integer $u\ge5$ with $4000u<2n-1$,
$$
 \Pr\big(i,j\text{ exist and }v_p(x_i-x_j)\ge12000u\big)
                \le 2^{3-u/2}.                                \tag{3}
$$
In the distance comparisons below use the circular distance between
the positions' block indices.

* If the distance is at most $256u$, orient the shorter arc forward
  from $i$ to $j$, using the forward order of offsets if the two
  are in one block. Reveal the choices on this arc including the
  endpoints, at most $256u+1$ variables. In
  $2^k x_j=3^d x_i+C'$ we now know $k,d,C'$. When $d>0$,
  $2^k-3^d$ is a unit at both primes, so equality of the residues
  forces a unique common residue. When $d=0$ there are at most
  three zeros in the arc. The same reasoning works at two, and
  at three the valuation is at most one since $x_i$ is a unit
  and $1\le k\le3$. Decode $600u$ more blocks from $j$ into
  the future at two or from $i$ into the past at three. At least
  $(600u-1)/2$ distinct choices occur there. Subtracting the
  revealed variables leaves at least $u/2$ fair bits forced.
* Otherwise work in the decoding direction for $p$. Take $v=u$
  if the distance of $i$ from $\sigma j$ exceeds $10u$ and
  $v=32u$ otherwise. Reveal the two current blocks and the next
  $8v$ blocks from $j$ in that direction. The $30v$ digits now
  known at $j$ would force the next $v$ blocks from $i$ since
  $30v\ge19(v+2)$. The direct windows are disjoint because their
  origins are more than $256u$ apart and they point the same way.
  The reflected window from $\sigma j$ points the opposite way.
  For $v=u$ it misses the $i$ window entirely. For $v=32u$ it
  meets that window in at most $10u+1$ blocks because its origin
  lies within $10u$ and the circle is longer than $4000u$.
  Removing these intersections, the center and the two revealed
  anchor choices leaves at least $u/2-3$ distinct fresh variables,
  counting each possible pair of reflected positions only once.

In both cases a specified block fixes its choice. A decoding that
is inconsistent only decreases the probability. This proves (3).

Take $u=\lceil10\log_2 s\rceil$ for the $O(s^2)$ pairs. For the
$O_K((\log s)^2)$ pairs with both levels at depth at most
$K\log_2 s$, take $u=\lceil10\log_2\log_2 s\rceil$. By two
union bounds, for each fixed $K$, with probability $1-o(1)$
we have simultaneously
$$
 P(x,y)\le s^A\ \text{ everywhere},\qquad
 P(x,y)\le(\log_2 s)^A\ \text{ for shallow pairs},
 \qquad A=400000.                                            \tag{4}
$$
The binary estimate also bounds every repeated future by
$O(\log s)$ bits.

## 5. Comparing real distances and bounding denominators

Use the [two-sided elementary bound](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
$|d\alpha-k|\gg d^{-40}$ for integers $d\ge1,k$. For any
nonempty forward arc of length $k$ with $d$ ones the logarithm
of its endpoint ratio is
$$
                d\alpha-k+\eta,\qquad 0\le\eta\le\delta .
$$
For $d=0$ the uncorrected absolute value is at least one.
Choose $K$ so that $\rho^{K\log_2 s}\ge s^{A+50}$.

For a shallow pair take the arc along one side or through the
minimum, whichever avoids the deep levels. Its length is
$O_K(\log s)$. The correction is less than $1/q$, so the
absolute log ratio is $\gg_K(\log s)^{-40}$. Converting back
to a difference gives
$$
 |x-y|\gg_K m(\log s)^{-40}\gg_K s(\log s)^{-40}.
$$
This suffices in (4). For a remaining pair let $X$ be the
larger value. We have $X\ge ms^{A+50}$. If the smaller value
is at most $X/2$, the result follows at once. Otherwise both
levels have starting values at least $X/32$. Take the forward
arc between the positions along one side or through the
innermost block, avoiding all levels shallower than both.
Throughout this arc the states are at least $X/32$.
The correction is $O(s/X)$ and the uncorrected gain has
absolute value $\gg s^{-40}$. Now $|x-y|\gg Xs^{-40}$, again
enough for (1). This proves the spacing conclusion for a fraction
$1-o(1)$ of choices.

To see how much of $D$ can cancel, fix all choices except the
$t=\lceil2\log_2 N\rceil$ innermost ones. The varying central
segment has fixed counts and length $O(t)$. Its $2^t$ words
are distinct by their token parses. Their offsets are distinct
integers of size $2^{O(t)}$. Indeed for a given length and odd
count the offset determines the initial residue modulo the
corresponding power of two, hence the entire parity list.
Differences of full offsets are differences of central offsets
times a fixed power of two times a fixed power of three.

For each choice $a$ let $G_a=\gcd(C_a,D)$ with $C_a$ its full
offset. Since $D$ is prime to six, any two distinct $G_a,G_b$
(indexed by different choices even if equal in value) satisfy
$\gcd(G_a,G_b)\le 2^{O(t)}$. For any $J$ choices,
$$
             \sum_a\log_2 G_a\le N+O(tJ^2).
$$
Indeed the product divides the lcm times the product of pairwise
gcds, as is seen prime by prime, and the lcm divides $D$.
Take $J=\lfloor\sqrt{N/t}\rfloor$. There can be fewer than $J$
choices with $\log_2 G_a>C_0\sqrt{Nt}$ for a sufficiently large
absolute constant $C_0$. This is a vanishing fraction of $2^t$,
uniformly in the frozen choices. Also
$D=2^N(1-2^{-\delta})$ and $\delta\gg s^{-40}$ by the same
elementary bound. Thus $\log_2(D/G_a)=N-O(\sqrt{N\log N})$
for a fraction $1-o(1)$ of all choices. This holds simultaneously
with (1). The unique minimum fixes the rotation and the $n-1$
binary choices give distinct words, completing the theorem.

The fraction of words losing any fixed positive fraction of
denominator bits is exponentially small. For $0<\tau<1$ choose $J$ fixed with $J\tau>4$,
and then $t=\lfloor c_\tau N\rfloor$ with $c_\tau>0$ small enough
to have $t<n$ and $O(tJ^2)\le N$ in the lcm bound. If $J$ choices
each gave $\log_2 h\le(1-\tau)N$, their gcd logarithms would sum
to at least $J(\tau N-O(\log N))>2N$, impossible. Thus the
fraction of those choices is at most $(J-1)2^{-t}$. This still
allows exceptions, which matter for the integer problem.

## 6. What remains of the repetition argument

* [Reading from both ends](Drop-spine-crt.md) places a lower
  bound of $2^{340}$ on any positive integer minimum consistent
  with the first 21 layers of the binary-choice family. When
  there is only one line of complex blocks, an integer return
  would require more than $2^{335}$ odd visits. With branching
  allowed below these layers the bound is $2^{171}$.
* [Looking at primes 5, 7 and 11](Drop-spine-primes.md) shows
  that the binary choices in §2 force a pair of distances
  divisible by five on any integer realization. Allowing more
  placements changes this conclusion.
* [Changing copies](Drop-imperfect-repetitions.md) gives a
  separation for weighted sums of starts. The proof also treats
  a regularly moving adjacent swap, where every copy can differ.
* [Branching excursions](Drop-branching-excursions.md) gives a
  second family with the same factor $\sqrt{s}$ in (1), many
  branches and only polynomial peak size.
* [Prime controls](Drop-free-excursions.md) shows that growing
  sets of local congruences and an integer path close to the
  minimum can coexist with pairwise spacing. That construction
  does not impose the shared-landing restrictions of §2.
* [Pairs of drops](Drop-paired-excursions.md) forces two gaps
  divisible by 72 at one occurrence under an additional restriction
  on the allowed blocks of an integer cycle.
* [Counting exponent words](Drop-escape-packing.md) bounds the
  number of low visits an integer orbit can accommodate when it
  avoids shared odd landings.

The missing implication is from **integer closure** to restrictions
on the variation of blocks, or to some other obstruction beyond
the size of a pairwise difference. No assertion here excludes all
nontrivial positive integer cycles.

Run the finite certificate from the project root with

~~~bash
python3 experiments/drop_spine_spacing.py
~~~
