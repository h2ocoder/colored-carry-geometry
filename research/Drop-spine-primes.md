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
returns. For this last assertion we give an explicit pair of
counts and a finite certificate. The construction does not prove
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
