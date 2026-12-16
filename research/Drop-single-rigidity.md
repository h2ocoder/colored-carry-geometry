# Rigidity when many first drops have a single start

[Exact checks](../experiments/drop_single_rigidity.py) ·
[First-drop tree](Drop-landing-tree.md) ·
[Rational examples](Drop-rational-cycles.md) ·
[Counting short words](Drop-cycle-dichotomy.md)

Take a nontrivial positive integer Collatz cycle with $s$ odd inputs
and $N$ shortened steps in its least period. Let $m$ be its minimum. Count one shortened step for each
halving, combining an odd multiplication $3x+1$ with its first halving.
For each odd start other than the minimum, stop at the first later value
strictly below that start. Let $K_y$ count the odd starts landing at
the occurrence $y$. Write
$$
 n_j=\#\{y:K_y=j\},\qquad D=s-2n_1,\qquad H_R=\#\{x\text{ odd}: x>Rm\}.
$$
A **single** is a destination with $K_y=1$. The [tree bound](Drop-landing-tree.md)
says $D\ge0$. If $s$ is odd the smallest possible value is at least one.

**Structural theorem.** The shortfall from perfect pairing satisfies
$$
 \boxed{4n_2+3n_3+2n_4\le3D,\qquad
        \#\{\text{odd starts of ordinary first-drop length 8}\}\le D.}
                                                               \tag{1}
$$
In particular, at $D=0$ every shared destination has **at least five**
odd starts and there is no length-eight drop. At least one shared
destination has exactly five odd starts. These five are the successive
pair boundaries of the shortened word $(110)^5 0$.

**Integer cycle theorem.** Suppose $m\ge2^{71}$ and $m\le4115s^2$.
Each row holds separately.

| Additional period assumption | Conclusion |
|---|---:|
| None | $D+H_{11}>s/200$ |
| $s\ge2^{120}$ | $D+H_{32}>s/400$ |
| $s\ge2^{300}$ | $D+H_{64}>s/1000$ |

For instance, if the odd values are all at most $11m$, there must
be more than $s/400$ fewer single destinations than $s/2$. At
perfect pairing, more than one in 200 odd visits must exceed $11m$.
The bound on $m$ in terms of $s$ holds throughout $s\le2^{16384}$ by
the [finite continued-fraction estimate](Cycle-product-band.md), §3.
The proof leaves open whether perfect pairing is possible for an
integer cycle with sufficiently large excursions.

## 1. One unit at each landing

Cut the cycle at the minimum, using an initial copy of $m$ as a
sentinel and a final copy as the root. Include even starts while
constructing the tree. For a visit $v$ let $p(v)$ be the most recent
earlier smaller visit, with $p(m)=m$ for the final root.
Write $q(v)=\log_2(v/p(v))$.

By the [tree identity](Drop-landing-tree.md#1-the-tree-of-first-drops),
each visit reached from an even input is a landing with children
$$
                 x_1,\ldots,x_K,\quad x_{K+1}=2y
$$
in chronological order, where $K=K_y\ge1$. The first $K$ children are
odd. The last child is the halving input. These values increase
strictly. Scanning the earlier values backwards gives
$p(x_1)=p(y)$ and $p(x_{i+1})=x_i$. A visit reached immediately from
an odd input has no children.

Build a second tree with an odd-input vertex for each $z$ and a
landing vertex for each $y$. These roles are separate even if an
odd input is itself a landing. Join $y$ to $p(y)$ and $x_1,\ldots,x_K$.
Give the edges the following positive weights.

| Odd endpoint of the edge | Weight |
|---|---:|
| $p(y)$ | $\log_2(x_1/y)$ |
| $x_i$, $1\le i\le K$ | $\log_2(x_{i+1}/x_i)$ |

The weights at $y$ telescope to one. To see that the graph is a tree,
follow each odd $z\ne m$ to its landing $y$ and then to $p(y)$.
This goes to a strictly smaller odd input, so every vertex connects
to the initial $m$. There are $s+(N-s)=N$ vertices and
$(s-1)+(N-s)=N-1$ edges.

**The weights at each odd input also telescope.** In fact their
sum at $z$ is
$$
             A_z=\log_2\frac{3z+1}{2z}.                        \tag{2}
$$
The edge at $p(y)$ has weight $q(x_1)-q(y)$ and the other edge
weights are $q(x_{i+1})$. For every child $v$ the positive $q(v)$
is credited to $p(v)$. If $v$ is also a landing, the negative
$q(v)$ is charged to that same odd input. The root has $q(m)=0$.
Thus the only remaining term at $z$ comes from its immediate
successor $(3z+1)/2$, which has no children. This proves (2).

Put
$$
 A=\log_2\frac{3+1/m}{2},\qquad \delta=2A-1 .
$$
We use $m\ge256$, which follows for nontrivial integer cycles by
checking descent of odd starts from 3 to 255. The same arguments
work for odd-denominator rational cycles of minimum at least 256.
Direct comparisons of powers give
$$
          A<10/17,\qquad 1/6<\log_2(9/8)<\delta<3/17 .
$$

Every single divides its unit between two odd vertices, neither
of which can contribute more than $A$. Both therefore contribute
at least $1-A$. Since $2(1-A)>A$, no odd vertex can serve two
singles. Call a vertex paired if incident with a single. Its total
remaining weight on **all** shared landings is at most
$A-(1-A)=\delta$. There are precisely $D$ unpaired odd vertices.

## 2. What small shared groups cost

Consider a landing $y$ with $K_y\in\{2,3,4\}$. Its at most five
neighbors cannot all be paired, since then its unit would be
at most $5\delta<1$.

Keep only these small shared landings, their unpaired odd neighbors
and the edges between them. In a connected component let $T$ be
the number of retained landings and $R$ the number of unpaired
neighbors. There are $T+R-1$ edges, since this is a subtree, and
$R\ge1$. The retained edges have total weight at most $AR$.
Each deleted edge from the $T$ landings to a paired endpoint
had weight at most $\delta$. Consequently
$$
 T\le AR+\delta\left(\sum_y(K_y+1)-(T+R-1)\right),
 \qquad
 \sum_y(1-K_y\delta)\le(1-A)R+\delta .                          \tag{3}
$$
Let $c=(1-4\delta)/2$. For $K=2,3,4$ we have
$1-K\delta\ge(6-K)c$ since $\delta\ge1/6$. Also
$$
 (3R+1)c-(1-A)R-\delta
   =\frac{(2-11\delta)R+1-6\delta}{2}
   \ge\frac{3-17\delta}{2}>0.
$$
Thus the integer $\sum_y(6-K_y)$ is at most $3R$. Summing over
the disjoint components proves the first inequality of (1).

## 3. Which short words cannot occur without an unpaired input?

Write $2^{e_i}x_{i+1}=3x_i+1$ for consecutive odd inputs. A word
of bits records one bit per halving, with 1 for an odd shortened
step. Here are two ways to identify an unpaired odd input.

* If $e_i\ge2$, the start $x_i$ drops immediately after the second
  halving. At that landing its edge is the one to the final sibling
  $2y=(3x_i+1)/2$. Its weight is all of $A_{x_i}>\delta$. If the
  landing is shared then $x_i$ is unpaired.
* If an odd $z$ and the following shortened value $w=(3z+1)/2$,
  also odd, share a landing, they are consecutive children of it.
  The edge at $z$ has weight $\log_2(w/z)=A_z>\delta$. Thus $z$
  is unpaired.

The two eight-operation words are $11010$ and $11100$. To see this,
the first step with negative log slope must occur at the last bit,
with three odd multiplications and five halvings. More explicitly,
at ordinary length eight there can be at most three odd steps since
each needs a halving and four would give slope above one. With at
most two odd steps the first drop already occurs by the fourth
halving. With three, avoiding an earlier drop requires the first
two bits to be 1 and three ones in the first four bits. The short
strict drops $10$ and $1100$ used here hold for $m\ge256$.

In $11010$ the last $10$ starts at the third odd input and lands
at the same destination. That third input is unpaired by the first
rule. In $11100$ the last $1100$ begins at the second odd input, so
the first input is unpaired by the second rule. These assignments
are injective within each word type by the fixed position shift.
They are disjoint across types since one selected input has
$e_i\ge2$ and the other has $e_i=1$. This proves the length-eight
inequality in (1).

**A stronger local restriction.** Along a stretch of paired odd
inputs the exponent word avoids
$$
     (2,\ \ge2),\qquad
     (1,\ (1,2)^r,\ 1,\ \ge3)\quad(0\le r\le3).                \tag{4}
$$

For the first pattern both odd inputs would have immediate drops,
which must each be single by the first rule. Let the first land at
the second input $w$, and let its preceding smaller input be $a=p(w)$.
The next single would have sole odd child $w$, hence the same
other neighbor $a$. This would use $a$ for two singles.

For the other patterns let $z$ be the first odd input and
$w=(3z+1)/2$ the next one. From $w$ the first-drop word is
$(110)^r1100$. In fact each $110$ sends $u$ to
$(9u+5)/8>u$, with both intermediate values larger still, and
there is one final halving. Its destination $y$ satisfies
$$
 \frac{y}{w}
   =\frac{(9/8)^{r+1}(1+5/w)-5/w}{2}
   <\frac{8}{(3+1/256)^2}\le 2^{-\delta}.
$$
If $y<z$, the second rule makes $z$ unpaired. This includes $r=0$.
Otherwise $r\ge1$ and $y$ is shared, since the final $1100$ also
drops for the first time there. The first child of $y$ is $w$
and $p(y)=z$, since the values between $w$ and $y$ exceed $w$.
This includes the return $y=z=m$ with the sentinel convention.
The weight at $z$ is $\log_2(w/y)>\delta$, again forcing an
unpaired input.

## 4. Perfect pairing forces a specific five-start word

Suppose $D=0$. Put $n=s/2$ and $h=N-3n$, the number of shared
landings. We have $h>0$ because $N>s\log_2 3$. By (1) every
shared landing has at least five odd children. There are $n-1$
odd children at shared landings in all. In particular
$$
                         n_5\ge6h-n+1.                         \tag{5}
$$

Contract each single together with its two odd neighbors into a
pair vertex. The resulting tree has $n$ pair vertices and $h$
shared vertices. Root it at the pair containing $m$. Each pair
consists of $z=p(w)$ and $x$, where $w$ is their single and
$x$ its odd child. The parent of a nonroot pair is the shared
landing of $z$. The parent of each shared $y$ is the pair
containing $p(y)$, and its $K_y$ children are the pairs containing
its odd children. These descriptions follow from the descending
path to $m$ in §1.

Consider a pair with no children and with parent $y$. Let $v$ be
the sibling immediately after $z$ at $y$, possibly $2y$. Then
the actual path from $z$ to $v$ consists of the three bits $110$.

1. Since $p(x)=z$, if $x$ were not the next value after $z$,
   it would be a landing with previous smaller input $z$.
   That would add a new edge at this pair, impossible. Thus
   $x=(3z+1)/2$.
2. Similarly $p(2w)=x$ and there is no room for an additional
   landing $2w$ with this neighbor. Therefore $2w=(3x+1)/2$.
3. Finally $p(v)=z$, but $v$ is not the immediate successor
   $x$, which drops to $w$. Thus $v$ is itself a landing.
   Its incidence with $z$ forces $v=w$, as $w$ and $y$ are the
   only landings incident with $z$ and $v$ precedes $y$.

There are at least $n-h$ such nonroot pairs. Indeed, of the
$n-1$ nonroot pairs at most $h-1$ can have children, since the
root pair has at least one child.

Choose a shared vertex farthest from the root. Each of its
$K$ child pairs has no children, so the path from its first
odd child to the landing is $(110)^K0$. Its slope is
$(9/8)^K/2$. The drop forces this to be below one. Since
$(9/8)^6>2$ and $K\ge5$, we must have $K=5$.
This exhibits a full block from the
[rational equality family](Drop-rational-cycles.md) inside
any perfectly paired cycle. It does not require the rest of
the period to be built out of those blocks.

### Residues and the exact gcd at the five-start landing

Continue to assume $D=0$ in an integer cycle. **Every odd child
of any shared landing is $3\bmod4$.** Indeed, it cannot be the odd
child of a single, so its paired role is $z=p(w)$ for some single $w$.
If its next shortened value were even, the following halving would
take it below $z$ without an intervening odd input. There would be
no possible odd child $x$ of $w$ with $p(x)=z$ and $x>z$. Thus
$(3z+1)/2$ is odd, giving the claimed residue.

There is more information at the particular five-start landing just
proved to exist. Write $x_1,\ldots,x_5$ for its odd starts and
$x_6=2y$. Each $110$ satisfies $8(x_{j+1}+5)=9(x_j+5)$.
Consequently
$$
      2y+5=\frac{9^5}{8^5}(x_1+5).
$$
The left side is odd, so $x_1+5=2^{15}t$ for an odd positive
integer $t$. This forces
$$
 \boxed{x_1\equiv32763\pmod{65536},\quad
        x_j\equiv3\pmod8\ (1\le j\le5),\quad
        3^{10}\mid 2y+5.}
$$
In fact $x_j+5=8^{6-j}9^{j-1}t$ for $1\le j\le6$.
The gcd of the four successive differences among the five starts
is $8t$. Thus the common divisor of their five drop distances is
exactly
$$
 \gcd_{1\le j\le5}(x_j-y)
    =\gcd\left(8t,\frac{6487t-5}{2}\right)
    =\gcd(8,x_1-y)\gcd(5,t).                                 \tag{6}
$$
For the last equality use that $t$ is odd and
$2(x_1-y)=6487t-5$. In particular the gcd divides 40, and its
only possible odd prime factor is 5. All eight divisors of 40
occur for finite trajectories of this form as $t$ varies over
the odd residues modulo 80. This last check makes no assertion
that any of these trajectories closes into a cycle.

## 5. Counting how often an integer cycle must break the pattern

Mark an odd visit if it is unpaired or exceeds $Rm$. Let $B$ be the
union count, so $B\le D+H_R$. We show $B>s/b$ for each row below.
The argument uses the window method of
[the earlier dichotomy](Drop-cycle-dichotomy.md), §§3–5.
Only (4) and the constants change. Here are the details for
reproduction.

| $R$ | $p$ with $s\ge2^p$ | $b$ | Block size $n$ | Alphabet maximum | Integer width before rounding |
|---:|---:|---:|---:|---:|---:|
| 11 | 36 | 200 | 256 | 5 | $\lceil173Q/50\rceil$ |
| 32 | 120 | 400 | 512 | 6 | $5Q$ |
| 64 | 300 | 1000 | 1024 | 7 | $6Q$ |

For the first row $s>2^{36}$ follows from $m\ge2^{71}$.
Summing odd log increments gives
$$
 \frac{103768467013}{65470613321}<\log_2 3<\frac Ns
  <\log_2 3+2^{-72}<\frac{10439860591}{6586818670}.
$$
The two outer fractions have determinant one. Every fraction
strictly between them has denominator at least the sum of their
denominators, which exceeds $2^{36}$. The checker obtains rational
log bounds by summing 50 terms of the series for
$2\operatorname{arctanh}((x-1)/(x+1))$, bounding the remaining
tail by a geometric series.

### Counting words on an unmarked stretch

A digit $e$ leaving an unmarked input satisfies
$2^em\le3Rm+1$. The resulting alphabet starts at 1 and ends
at the maximum in the table. Put $Q=2^{40}$, $P=643173071355$
and add $P-Q(e-1)$ at each letter. In these units the true log
change differs from this increment by less than $1+Q/(2m)$
because
$$
 \log_2(x_{i+1}/x_i)=\log_2 3-e_i+\log_2(1+1/(3x_i)),
 \qquad P<Q\log_2(3/2)<P+1 .
$$
For any stretch of up to $n$ edges this gives a total error
below $2^{20}$. Thus an unmarked word must obey (4) and its
integer partial sums must have spread less than the tabulated
width plus $2^{20}$. Here $\log_2 11<173/50$.

Count such words by storing the longest suffix that is a proper
prefix of a forbidden word, rejecting completed forbidden
suffixes. The partial sums have a unique minimum since
$\gcd(P,Q)=1$ and $n<Q$. At each possible position and suffix
state of this minimum, shift it to zero. Count walks backwards
and forwards staying in the permitted interval, with the empty
suffix state required at the initial vertex. Multiply these
two counts and sum over the choices at the minimum. Each
admissible word has exactly one such split.

Write $A_j$ for the count of $j$-edge words up to the block
size $n$. The checker verifies $A_n<\lambda^n$ and
$A_j<C\lambda^j$ for $0\le j\le n$. By cutting longer
stretches into blocks of $n$ and a remainder, $C\lambda^j$
then bounds the number of unmarked words at every length $j$.

| $R$ | $\lambda$ | $C$ | $F$ | $J$ | Cutoff $K$ | $1/t$ | $v$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 11 | 1.55 | 15 | 249 | 132 | 170 | 25000 | 1.641 |
| 32 | 1.63 | 43 | 438 | 583 | 380 | 230000 | 1.686 |
| 64 | 1.68 | 111 | 624 | 1416 | 800 | 1400000 | 1.707 |

### Distinguishing the endpoints

Choose $k$ least with $2\cdot3^k>(R-1)m$. Two equal exponent
words of length $k$ have endpoint difference divisible by
$2\cdot3^k$ since the common affine offset cancels and both
endpoints are odd. Thus windows ending at unmarked visits
have distinct words. Minimality of $k$ and $m\le4115s^2$
give $s>3^{k/2}/F$ since $3(R-1)4115<2F^2$.

Suppose $B\le s/b$. For $k<K$ at least $(1-(k+1)/b)s$ windows
are entirely unmarked. For each $1\le j<K$ the checker verifies
at least one of
$$
 bA_j<(b-1-j)2^p,\qquad
 (bFA_j)^2<(b-1-j)^2\,3^j.
$$
Taking $j=k$ contradicts this many distinct words.

For $k\ge K$ retain all windows with both endpoints unmarked.
There are at least $(1-2/b)s$ of them. Their mean number of
interior marks is at most $(k-1)/(b-2)$, since each mark occurs
in at most $k-1$ interior positions across the windows.

A run of $r$ marks between two unmarked vertices spans $r+1$
edges. By the log formula its exponent sum is below
$w+(8/5)(r+1)$, with $w=4$ for $R=11$ and $w=6$ otherwise.
Thus there are at most
$$
        \binom{\lfloor w+(8/5)(r+1)\rfloor}{r+1}\le L^r
$$
lists of positive exponents. Take $L=21$ for the first row
and $L=36$ otherwise. Check $r=1,2$ directly and use
$2^{w+(8/5)(r+1)}<L^r$ from $r=3$ onward.

With fixed positions of $a$ marks in $\ell$ runs the number of
possible words is therefore at most
$$
       L^a C^{\ell+1}\lambda^{k-a-\ell}
          \le C\lambda^k J^a
$$
by $\ell\le a$, $C>\lambda$ and $LC<J\lambda^2$. Weight
each retained window by $t^a$. Convexity and the mean bound give
the first inequality below. Summing over subsets of the $k-1$
interior positions gives the second.
$$
 (1-2/b)s\,t^{(k-1)/(b-2)}
     \le\sum_{\rm retained} t^a
     \le C\lambda^k(1+Jt)^{k-1}.
$$
Finally the checker verifies
$\lambda(1+Jt)t^{-1/(b-2)}<v<\sqrt3$ and
$CF(v/\sqrt3)^K<1-2/b$. These imply
$(1-2/b)s<Cv^k<(1-2/b)s$, a contradiction.

## Reproduction

From the project root run the following with Python 3.10 or later
and assertions enabled.

~~~bash
python3 experiments/drop_single_rigidity.py
~~~

Only the standard library is needed. In addition to the numerical
certificate, the script checks the weight identities by rational
products on one equality example and 93 adjacent swaps of its
shortened word. The examples are diagnostics. The tree argument
proves the structural assertions.
