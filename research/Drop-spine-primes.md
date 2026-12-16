# When the placement of simple blocks forces a shared factor five

[Exact checker](../experiments/drop_spine_primes.py) ·
[The nested construction and its first drops](Drop-spine-spacing.md)

In the nested returns studied here, five or six different odd starts
first drop to each shared destination. Their distances are odd, and
just one is divisible by three. What happens at the next prime?

**Factor five distinguishes two placements of the same blocks.**
With one or two simple blocks before each inner return, two
distances at a common landing must both be divisible by five.
In fact this happens at a positive proportion of levels.
Allowing all placements makes it possible to avoid shared factors
$2,3,5,7,11$ simultaneously, even on actual positive rational
returns. We give an explicit pair of counts and a finite certificate.
Sections 5–6 prove the same avoidance for infinitely many periods,
simultaneously with a spacing inequality at every pair of states.
The construction does not prove
the existence of any nontrivial integer cycle.

For a rational we discuss divisibility by a prime only when the
denominator is coprime to that prime. Subtract the two values
modulo the prime using the inverse of each denominator.
The factor-five assertion applies whenever the states are
defined modulo five, in particular to any integer realization.

## 1. The two sides of one level

Use the [spine construction, §§2–3](Drop-spine-spacing.md#2-an-infinite-family-with-a-single-line-of-nested-blocks).
Write $g=\log_2(9/8)$ and let $n/q$ be an upper continued
fraction convergent of $g$ with $n\ge17$. Put
$$
 q_0=0,\quad q_i=\lceil i/g\rceil\ (1\le i<n),\quad
 q_n=q,\qquad b_i=q_i-q_{i-1}-2 .
$$
In shortened bits, $O=11$, $A=110$, $Z=11000$. Their maps are
$$
 O(x)=(9x+5)/4,\quad A(x)=(9x+5)/8,\quad Z(x)=(9x+5)/32 .
$$
Read concatenations in time order. The nested blocks are
$$
 V_1=O A^4 Z,\qquad V_i=O A^{p_i}\,V_{i-1}\,A^{b_i-p_i}Z,
 \qquad 0\le p_i\le b_i,\quad b_i\in\{3,4\}.
$$
There are $q_i$ tokens in $V_i$. The full return has
$s=2q$ odd inputs, $N=3q+n$ bits and affine equation
$2^N m=9^q m+C$ at its minimum. Write $D=2^N-9^q>0$.
Every placement gives a positive rational cycle. The real
ordering and first-drop results from the linked proof use the
whole range $0\le p_i\le b_i$.

At level $i$ write $u,y$ for the initial and final values.
The boundaries between the opening $O$ and closing $Z$ are
$z_0=O(u),\ldots,z_t=Z^{-1}(y)$. Include both endpoints of the
inner block when present. The starts at these boundaries all
first drop to $2y$. These are all the shared landings. We ask if
two or more of the distances $z_j-2y$ vanish at the same prime.

## 2. A test at five that uses only the counts

Modulo five, $O,A,Z$ multiply by $1,3,2$, respectively. Hence
$$
 h_i=q_i+i\bmod 4,\qquad y\equiv 3^{h_i}u\pmod5.
$$
Indeed $V_i$ has $i$ opening and $i$ closing tokens, and
$2\equiv3^3\bmod5$. If any token boundary is zero modulo five
then all are, and every distance at every shared landing is
divisible by five. Otherwise the return requires
$$
                         q+n\equiv0\pmod4 .                      \tag{1}
$$
Equivalently, $5\mid D$. If (1) fails then $5\nmid D$, so even
the rational return has all the stated multiples of five.

Assume the boundaries are units. At the bottom level $h_1=3$,
so exactly one of $z_0,\ldots,z_4$ matches $2y$, namely $z_2$.
For $i\ge2$ put $b=b_i$, $p=p_i$, $h=h_i$. The boundaries on
the two sides are disjoint as occurrences. Their residues are
$$
 \begin{aligned}
 z_j&\equiv 3^j u &&(0\le j\le p),\\
 z_{t-j}&\equiv 3^{h+1-j}u &&(0\le j\le b-p).
 \end{aligned}
$$
Here $Z^{-1}(y)\equiv3y$. The target is $2y\equiv3^{h-1}u$.
Thus the exact number of matching distances is
$$
 \boxed{\#\{0\le j\le p:j\equiv h-1\bmod4\}
                              +\mathbf{1}_{b-p\ge2}.}           \tag{2}
$$
The placements giving at most one match are as follows.

| $b$ | $h=0$ | $h=1$ | $h=2$ | $h=3$ |
|---:|---|---|---|---|
| 3 | 0, 1, 2, 3 | 2, 3 | 0, 2, 3 | 0, 1, 2, 3 |
| 4 | 0, 1, 2, 3, 4 | 3 | 0, 3, 4 | 0, 1, 3, 4 |

In particular when $b=4,h=1$, the choices $p=1,2$ force
**both $z_0$ and $z_{t-2}$** to match $2y$. This already
occurs at $i=3$ since $q_2=12,q_3=18$. More generally put
$f=1/g-5\in(0,1)$. For $2\le i<n$ the two conditions $b_i=4$
and $h_i=1$ together mean that $i(6+f)$ reduced modulo four
lies in $(0,f)$. Indeed $q_i+i=\lceil i(6+f)\rceil$ and the
increment of this ceiling is seven precisely on the fractional
part interval $(0,f)$. By equidistribution of irrational rotations
the proportion of such levels tends to $f/4$. In particular the
restricted placements force shared factors of five at a fraction
at least $f/4-o(1)$ of the shared landings, whenever reduction
modulo five is defined.

## 3. Simultaneously testing seven and eleven

**Theorem.** With the full range $0\le p_i\le b_i$, a closed
assignment of boundary residues modulo $5\cdot7\cdot11$ with
at most one matching distance per prime at each shared landing
exists exactly when (1) holds. A closed assignment satisfies
the token equations and has the same initial and final residue.

If in addition
$$
                   5\parallel D,\qquad \gcd(D,77)=1,            \tag{3}
$$
there are at least $4^{(n-18)/9}$ distinct positive rational
cycles of these counts avoiding a shared factor from
$\{2,3,5,7,11\}$ at every common first-drop destination.
Their reduced denominators are coprime to all five primes.

The difference between modular and actual closure matters.
When $5\mid D$, merely finding a nonzero solution modulo five
does not tell us whether $m=C/D$ is a unit at five. We therefore
track an additional digit of the affine offset.

### The residue data

For a block $V_i$ keep triples
$$
               (x,y,w)\in(\mathbb Z/77)^2\times\mathbb Z/5 .
$$
Here $x,y$ are the input and output modulo 77 and
$w=V_i(0)/5\bmod5$, using the affine map of the word. To compute
$w$, replace each token $(9v+5)/2^e$ by $(9v+1)/2^e$.
This conjugates the old maps by scaling the input and output
by five. The scaled block modulo five is $v\mapsto3^{h_i}v+w$.

At the bottom try every one of the 77 choices for $z_0$, append
its four successive $A$ images, and recover $x=O^{-1}(z_0)$,
$y=Z(z_4)$. For a further level take any surviving inner triple
$(x,y,w)$ and a placement allowed by (2) for the new phase.
The new list of boundaries modulo 77 is
$$
        A^{-p}(x),\ldots,A^{-1}(x),x,\ y,A(y),\ldots,A^{b-p}(y).
$$
Each flank includes its endpoint once, even if the exponent is
zero. Recover the outer input and output by $O^{-1}$ on the first
entry and $Z$ on the last. At every level discard a list if two
entries match twice the outer output modulo seven or if two
entries match it modulo eleven. Compute the new offset by applying
the scaled outer tokens around the scaled inner map at input zero.
Update the phase by $h\gets h+b+3\bmod4$.

These rules are exact. The maps are invertible modulo 77 and
the phase is determined by the counts. For each fixed placement
the map from inner to outer triples is injective since the
two endpoints transform separately by invertible affine maps
and the offset transforms with a unit coefficient modulo five.

### Why a finite check suffices for all lengths

Put $\tau=6-1/g$, so $1/9<\tau<1/8$. For $i<n$ one has
$q_i=6i-\lfloor i\tau\rfloor$. Thus $b_i=3$ precisely at the
jumps of $\lfloor i\tau\rfloor$. The first is at 9 and consecutive
jumps are eight or nine levels apart.

The final $b_n=3$ also fits this pattern. Write
$\delta=n-qg$. For $1\le j\le9$,
$$
 q_{n-j}=q-\lfloor(j-\delta)/g\rfloor=q-\lfloor j/g\rfloor.
$$
Indeed $\lfloor j/g\rfloor<q$ and
$j-g\lfloor j/g\rfloor>\delta$ by the convergent property
in the linked construction. Hence the last two threes are
at $n-8$ and $n$, separated by seven fours.

Start at level 16 after the bottom level, seven fours, one three
and seven more fours. Next read either a three immediately or
one four followed by a three. If this three ends the word, test
for closure. Otherwise read seven more fours and repeat.
Call the places just before each such choice checkpoints.
At a checkpoint keep the phase and the **entire set** of reachable
triples. The checker compares sets by equality. There are just
five possibilities. In each transition column the letter is the
next checkpoint and the number is the minimum number of incoming
paths over its output triples, counting one path at each current
triple before taking that transition.

| Checkpoint | Phase | Number of triples | $3,4^7$ | $4,3,4^7$ |
|---|---:|---:|---|---|
| A, initial | 3 | 26,599 | B, 14 | C, 29 |
| B | 2 | 26,635 | C, 12 | D, 4 |
| C | 1 | 20,210 | D, 4 | E, 40 |
| D | 0 | 24,140 | E, 11 | B, 40 |
| E | 3 | 26,600 | B, 14 | C, 29 |

Here $4^7$ denotes seven successive fours. The terminal choice
can have phase zero from B with a three, or from A or E with
a four followed by a three. In every such case 28,510 triples
are reachable. **All 308 triples with $x=y$ and $w\ne0$ occur.**

For closed residues take any of these triples and any unit start
modulo five. The phase-zero condition closes the return at five.
The Chinese remainder theorem combines the three prime tests.
Conversely (1) was necessary by §2.

Under (3) the fixed point $C/D$ reduces modulo 77 to the unique
solution of the fixed point equation there. Thus its residues
are the selected ones. Moreover $w=C/(5\cdot2^N)\bmod5$ is
nonzero, so $5\parallel C$ and $C/D$ is a unit at five. Every
token boundary stays a unit at five. This proves the avoidance
for actual rational cycles, including two and three by §1.

Fix one accepting triple and one path through the terminal choice.
There are at least $(n-18)/9$ complete transitions between
checkpoints. Tracing backwards, each has at least four paths for
the given output. Injectivity for fixed placements makes their
placement sequences distinct. The unique minimum fixes the
rotation of the orbit. From that start the tokens can be recovered
by reading two ones followed by all zeros up to the next one.
The numbers of $A$ tokens between openings recover the placements.
Thus these are distinct cycles.

The freedom can even be localized. Across eight complete
transitions each output has at least $4^8$ paths, more than the
26,635 possible input triples. Two paths therefore have the
same input and output but different placements. Starting at a
fixed acceptable output and working backwards in groups of eight
transitions gives independent binary choices on disjoint groups
of 64 to 72 levels. Each preserves the three residue tests.

## 4. An explicit instance

The exact checker verifies the upper convergent
$$
           n=67{,}555{,}442{,}940{,}169{,}181,\qquad
           q=397{,}560{,}349{,}370{,}386{,}783 .
$$
Here $D$ has residues $20,2,9$ modulo $25,7,11$, respectively.
This proves actual rational examples with
$795{,}120{,}698{,}740{,}773{,}566$ odd visits. No claim of
infinitely many convergents satisfying (3) is needed.

Run the certificate with Python 3.10 or later and assertions enabled.

~~~bash
python3 experiments/drop_spine_primes.py
~~~

The code bounds $\ln 2,\ln 3$ using the first 80 odd powers
of $v=(x-1)/(x+1)$ in $2\sum_{j\ge0}v^{2j+1}/(2j+1)$, with
remainder at most $2v^{161}/(161(1-v^2))$. Both endpoints give
identical continued fraction digits through the indicated pair.
All other checks use modular or integer arithmetic. The certificate
propagates sets of residues without expanding the enormous orbit.

## 5. Infinitely many periods from prescribed count residues

**Theorem.** For infinitely many $s$ there are exponentially many
distinct positive rational cycles of least odd period $s$ such that
no two first-drop distances at one occurrence have a common factor
from $\{2,3,5,7,11\}$. The common denominator is coprime to these
five primes. The minimum satisfies $m\gg s$, the peak exceeds
$2^{cs}m$ for an absolute $c>0$, and only $O(1+\log R)$ states
are at most $Rm$ for every $R\ge1$. We can also impose
$$
 |x-y|\ \ge\ \sqrt{s}\,2^{v_2(x-y)}3^{v_3(x-y)}
 \quad\text{for every two distinct states},                   \tag{4}
$$
with $\log_2$ of the reduced denominator equal to
$N-O(\sqrt{N\log N})$. In particular these cycles are nonintegral.

We relax one condition from §1. Instead of requiring that $n/q$
itself be a convergent, take
$$
 n\equiv 1,\quad q\equiv 3\pmod{60},\qquad
                   0<\delta=n-qg=O(1/q).
$$
The modular powers in $D$ now give $D\equiv 2^{10}-9^3=295$
modulo each of $25,7,11$, since their Euler totients divide 60.
Thus (3) holds.

**Finding the counts.** Let $a/Q$ run through convergents to $g$
with $Q\to\infty$. Put $\theta=(1-3g)/60$. The residues $ka/Q$
modulo one for $Q\le k<2Q$ run through the full grid of mesh
$1/Q$. Choose such a $k$ and an integer $v$ so that
$$
                    2/Q<\theta+v-ka/Q<4/Q.
$$
Replacing $a/Q$ by $g$ costs less than $2/Q$. Hence
$n=1+60v,\ q=3+60k$ have the required properties. This choice
does not rely on a distribution result for convergents.

**Checking the ordering.** Use the same $q_i$ and nested words.
The final nine levels have the same counts as before since
$\delta\to0$ and $\lfloor(j-\delta)/g\rfloor=\lfloor j/g\rfloor$
for fixed $1\le j\le9$ and large $q$. This suffices for the
checkpoint calculation. It remains to check that the added
constant in each odd step does not change the first drops.

The positive rational fixed point again follows the prescribed
parities since $D$ is coprime to six. Every proper $V_i$ strictly
increases its start because $q_i g-i>0$. Each $A$ also increases.
All states in such a block are at least the input, by induction
on the children and the explicit $Z$ steps. The analogous assertion
at the root uses equality of the two endpoints. Thus $m$ is the
minimum and each deeper level begins at least $\rho=9/4$ times
as high. The positive logarithmic corrections
$\log_2(1+1/(3x))$ at odd inputs sum to $\delta$ by telescoping.
In particular $m\gg q$. Each level contributes at most 12 odd
inputs of its own, so the correction on $V_i$ at depth $j=n-i$
is at most
$$
                   \min\{\delta,\ O(\rho^{-j}/m)\}.            \tag{5}
$$

For a proper block the margin between its log slope and $g$
is $i-(q_i-1)g>0$. The [elementary two-sided estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
gives $|ag-b|\gg a^{-40}$ for every positive integer $a$ and
integer $b$, using $g=2\log_2 3-3$. Hence the margin is
$\gg q^{-40}$. For $j>100\log_2 q$ this exceeds (5).
For $1\le j\le100\log_2 q$ put $d=\lfloor j/g\rfloor$. Then
$j-dg\gg(\log q)^{-40}>\delta$ for large $q$. Thus
$q_{n-j}=q-d$ and the margin is
$\delta+(d+1)g-j>\delta$.

Consequently every proper $V_i$ takes its input $u$ to
$u<y<(9/8)u$, as required in the first-drop proof. The
avoidance conclusion and number of choices now follow from §3.
Each level owns a bounded number of states between its input and
16 times that input. The depth growth proves the claimed height
and low-visit bounds.

## 6. Keeping the spacing inequality while avoiding five primes

We detail how the independent choices at the end of §3 fit the
[spacing and denominator argument, §§4–5](Drop-spine-spacing.md#4-bounding-simultaneous-coincidences).
Group the complete checkpoint transitions in eights starting
at the outside. Fix the remaining inner levels and the terminal
choice. For each group retain two different placement sequences
with the same incoming and outgoing triple. Choose between them
by independent fair bits. There are $\asymp s$ such groups.

The two flanks of each group give two blocks on the circle of
bits. Include the fixed outer one or two levels in the outermost
pair of blocks. The fixed central block contains the innermost
16 levels and at most seven remaining transitions. Thus it has
between 16 and 79 levels. Every block on the circle, central
one included, has at least 128 bits, at least 128 ones, and at
most 1,600 bits. For the flanks use 64 to 74 levels each with
between two and 17 bits and at least two ones. For the center
use 16 to 19 bits and at least ten ones per level. Reflection
interchanges the two blocks carrying the same random bit.
Either flank determines the choice, since the runs of $A$ tokens
between markers recover its placement sequence. A zero-length
run means consecutive markers.

At a specified position with its block revealed, $1600(v+2)$
binary digits determine the next $v$ blocks and that many ternary
digits determine the preceding $v$. This is the same token
decoding as in the linked proof. Forward, two ones are followed
by zero, one or three zeros. Backward, the last token is read
from $5/2^e\bmod9$ with $e=2,3,5$. The number of markers per
block is fixed. One extra block covers lookahead. Conversely,
revealing the current block and $20v$ blocks in the decoding
direction fixes at least $2560v$ digits, enough for $v\ge5$.

For clarity let $B$ be the number of blocks on this circle.
For two distinct possible positions $i,j$, a prime $p=2,3$
and an integer $u\ge5$ with $10000u<B$, we have
$$
 \Pr(i,j\text{ exist and }v_p(x_i-x_j)\ge5{,}000{,}000u)
                         \le 2^{3-u/2}.                       \tag{6}
$$
Use block indices and offsets to specify positions. Distances
in the proof count blocks around the shorter arc.

* At distance at most $1280u$, expose the short oriented arc
  including both anchor blocks. Equal residues determine the
  common residue via the affine equation on that arc. Indeed
  $2^k-3^d$ is a unit at both primes for $k$ bits with $d>0$
  ones. For $d=0$ it is a unit at two, and at three equality
  to the indicated precision is impossible since $1\le k\le3$
  and every state is a unit at three. Decode $3000u$ further
  blocks in the appropriate direction. This costs at most
  $1600(3000u+2)$ digits and forces at least
  $(3000u-1)/2-(1280u+1)>u/2$ previously unknown bits.
* At larger distance, take $v=u$ if $i$ is farther than $24u$
  from the reflection of $j$, and $v=64u$ otherwise. Expose
  the anchors and the $20v$ blocks from $j$ in the decoding
  direction. Equal residues force the $v$ blocks from $i$ in
  that direction. The direct windows are disjoint. The reflected
  window points backwards and misses the forced window in the
  first case. In the second case it meets at most $24u+1$ of
  its blocks. Allowing for the fixed center and both anchors,
  and counting reflected copies only once, leaves at least
  $u/2-3$ fresh bits.

This proves (6). The two union bounds of the linked proof use
$u=\lceil10\log_2 s\rceil$ everywhere and
$u=\lceil10\log_2\log_2 s\rceil$ on the $O_K((\log s)^2)$ pairs
with both levels of depth at most $K\log_2 s$. Thus with probability
$1-o(1)$ the valuation product in (4) is at most $s^A$ everywhere
and $(\log_2 s)^A$ on the shallow pairs, with $A=200{,}000{,}000$.
Take $K$ such that $\rho^{K\log_2 s}\ge s^{A+50}$.
The real-distance comparison in the linked §5 applies unchanged.
On a shallow arc the correction $O(1/q)$ is smaller than the
$(\log s)^{-40}$ separation. On a deep arc with larger endpoint
$X$ and smaller endpoint above $X/2$, all states along the arc
through the deeper levels are at least $X/32$. The correction
$O(s/X)$ is smaller than the $s^{-40}$ separation. This proves (4).

Finally freeze all but the $\lceil2\log_2 N\rceil$ innermost
independent choices. The variable central segment still has
length $O(\log N)$ and fixed counts. Its different words have
distinct integer offsets. The pairwise gcd argument of the linked
§5 therefore gives the same reduced denominator bound for a
fraction $1-o(1)$ of choices, since
$D=2^N(1-2^{-\delta})$ and $\delta\gg q^{-40}$.
Together these conclusions hold for exponentially many distinct
cycles.
