# How a missing prime power shows up in overlapping drops

[Exact checks](../experiments/drop_determinant_obstruction.py) ·
[First-drop tree](Drop-landing-tree.md) ·
[Closing a fixed stretch](Drop-return-cost.md) ·
[Rational cycles](Drop-rational-cycles.md)

Take a candidate Collatz parity word with $s\ge1$ odd inputs and $N$
shortened steps. Its return coefficient is $T=2^N-3^s>0$.
Write $C$ for the constant in its return equation $Tx=C$.
The word always closes on positive rationals. Let
$$
                         h=T/\gcd(T,C)
$$
be the reduced denominator. The question for integer closure is
whether $h=1$.

Suppose the rational orbit has minimum at least 32 and the word
is a least period. Start the first strict drop test at every odd
visit except the minimum. A distance is **shared** here if another
odd start first drops to the same occurrence of the same endpoint.

**Theorem.** For each $p^a\Vert T$ with $v_p(C)<a$, more than
$2s/15$ different odd starts have shared distances whose reduced
denominators contain the entire missing power $p^{a-v_p(C)}$.
The starts can depend on $p$. Equivalently these distances fail the
integer test at $p$, with exactly the same deficit as the whole word.

In fact a single difference of two distances at an appropriately
chosen landing has reduced denominator **exactly $h$**. One can
choose the pair by looking for an innermost interval in the
first-drop tree. There are also linearly many tests using one or
two such differences (§4).

The result says how often a failure of closure must be visible.
It does not prove that a prime power is missing on every candidate
word. A particular pair can conceal a failure, even when it accounts
for all the odd starts at its landing (§6).

## 1. The determinant of two complementary arcs

A bit 1 applies $(3x+1)/2$ and a 0 applies $x/2$. On rationals
with odd denominator the parity is that of the numerator. For any
arc $A$ of $k$ bits with $d$ ones put
$$
 U_A=2^k,\quad V_A=3^d,\quad D_A=U_A-V_A,\qquad
 F_A(x)=\frac{V_Ax+C_A}{U_A}.
$$
Starting at zero, append a 0 without changing $C_A$. Appending a
1 after $j$ bits sends $C_A$ to $3C_A+2^j$.

Let $A$ go from visit $i$ to visit $j$ and $B$ be the rest of the
period. Write $C_i,C_j$ for the constants of the full words $AB,BA$.
Then $x_i=C_i/T$ and $x_j=C_j/T$. The recurrence
$2C_{i+1}=3^{b_i}C_i+b_iT$ gives the prescribed parity $b_i$
because $T$ is odd. It also shows $\gcd(C_i,T)=\gcd(C,T)$ since
$T$ is coprime to six. All visits thus have the same denominator.

Subtracting
$C_i=V_B C_A+U_A C_B$ and $C_j=V_A C_B+U_B C_A$ gives
$$
 \boxed{T(x_i-x_j)=D_A C_B-D_B C_A=:H_{ij}.}                   \tag{1}
$$
For each prime power in $T$, the exact cancellation is controlled
by the *counts* in $A$ as follows.
$$
 U_A H_{ij}= D_A C_i-T C_A,\qquad
 \boxed{\operatorname{den}(x_i-x_j)=\frac{h}{\gcd(h,D_A)}.}     \tag{2}
$$
Indeed $\gcd(T,H_{ij})=\gcd(T,D_A C_i)$ since $U_A$ is a unit
modulo $T$. Here $\operatorname{den}$ always means positive
denominator in lowest terms, with $\operatorname{den}(0)=1$.

For any nonempty list of arcs $A_e$ this gives the precise inverse
test
$$
 \operatorname{lcm}_e\operatorname{den}(x_{i_e}-x_{j_e})
       =\frac{h}{\gcd(h,D_{A_1},D_{A_2},\ldots)}.               \tag{3}
$$
Thus one recovers the entire denominator if and only if the gcd
on the right is 1. If the arc defects have gcd 1, the cancellation factor can be
computed directly from the determinants by the following identity.
$$
           \gcd(T,H_{i_1j_1},H_{i_2j_2},\ldots)=\gcd(T,C).
$$
All of these tests are for a fixed return word. Computing the
determinants uses the complementary arcs as well as the drops.

## 2. A forest of overlapping pairs

Cut the period at the minimum, keeping its initial and final copies.
The initial copy has no strict drop. At each landing, list in time
order the odd starts with that first drop. Call two consecutive
members of the list siblings and draw the interval from the earlier
member $x$ to the later one $z$. The associated displacement $z-x$
is the difference of their two distances to the common landing.

If the landing is $y$ then $y<x<z<2y$. Every visit strictly inside
the interval is **above $z$**. Indeed, otherwise the smallest
intervening value would also fall first to $y$. That value must
be odd, since an even value below $z<2y$ would immediately halve
below $y$. This would insert another odd start between $x$ and $z$.

Consequently the intervals cannot cross. A crossing in the order
$i<u<j<v$ would force $x_u>x_j$ and $x_j>x_v>x_u$.
They may touch at an endpoint. A strictly contained interval
has both endpoints in the interior, since each odd start has one
landing and has at most one adjacent sibling on either side.
Order the intervals by containment to get a forest. A child in this
forest is a maximal strictly contained interval. Write $F$ for the
number of roots.

**Counting lemma.** There are $J=2s-N-1$ intervals. The subtree
rooted at an interval with $d$ odd inputs in $k$ steps has size
$$
                              2d-k .                            \tag{4}
$$

To prove the first count, every step from an even input $2y$ to
$y$ has at least one odd start dropping to $y$. One way to see
this is to scan back from $2y$ toward the most recent value below
$y$, using the initial minimum when $y$ is the final minimum.
Call that earlier value $w$. Its immediate successor is less than
$2w\le2y$. Hence the smallest value strictly between $w$ and $2y$
exists and lies in $(y,2y)$. It first falls at $y$ and must be
odd. No rising step ends a drop. The $s-1$ odd starts therefore
occupy $N-s$ landings, giving $J$ adjacent pairs.

On an interval from $x$ to $z$, all $d-1$ interior odd starts
first fall by $z$. The $k-d$ steps from even inputs there all
receive odd starts, and none can receive one from outside the
interval, since $x$ is lower than all their destinations.
There are $(d-1)-(k-d)$ adjacent pairs inside. Include the
interval itself to obtain (4).

Set $\gamma=\log_2(3+1/32)<8/5$. Multiplying step ratios gives
$N\le\gamma s$. In particular $J>2s/5-1$ and $J\ge1$, since
$s=1,2$ allow no integer $N$ in $(s\log_2 3,8s/5)$.

## 3. The two possible changes along a single-child link

For a leaf of the forest, (4) says $k=2d-1$. A sibling interval
has positive log gain $u=\log_2(z/x)$ and
$$
 0<u\le d\gamma-k,\qquad u\le\gamma-1 .
$$
The second bound follows since the first step from $x$ reaches
at least $z$. Thus a leaf has $d\le2$. The possibilities are
$$
 (d,k)=(1,1)\ \text{or}\ (2,3),\qquad
 \text{bits }1\ \text{or }110,\qquad D_A=-1 .
$$
The word $101$ would have fallen at its second step.
The two displacements are $(x+1)/2$ and $(x+5)/8$ respectively.
By (2) either has denominator exactly $h$. In particular the
difference of the two selected distances is integral precisely when
the whole word closes on integers.

Now take a parent interval $A$ with just one child $A'$. Write
$r=d-d'$ and $l=k-k'$. Subtracting subtree sizes gives
$2r-l=1$. The parent contains at least one additional odd input,
its own start. In fact
$$
                     (r,l)\in\{(2,3),(3,5)\}.                   \tag{5}
$$

Indeed if $r=1$, then $l=1$, whereas there is a step outside the
child at both ends. For $r\ge4$, subtract the log gains. Only the
steps outside the child contribute, so
$$
 u-u'\le r\gamma-l=1-r(2-\gamma)\le4\gamma-7<1-\gamma ,
$$
contrary to $u>0$ and $u'\le\gamma-1$. This proves (5).

A common divisor of $D_A,D_{A'}$ divides $2^l-3^r$, by subtracting
$2^l D_{A'}$ from $D_A$ and cancelling $3^{d'}$. Thus
$$
 \gcd(D_A,D_{A'})\ \mid\
 \begin{cases}
  1 &(r,l)=(2,3),\\
  5 &(r,l)=(3,5).
 \end{cases}                                                    \tag{6}
$$

There cannot be three consecutive single-child links all of type
$(3,5)$. Summing their log gain differences would give
$u_{\rm outer}-u_{\rm inner}\le9\gamma-15<1-\gamma$.

**Removing the exception at 5.** Use the original distances
themselves on a parent and its only child. When $(r,l)=(3,5)$,
the later start of the child drops by the endpoint of the parent.
Its drop uses at most two odd inputs, because at least one of the
three extra inputs occurs before the child. With minimum at least
32, such a first drop has bits $10$ or $1100$ and defect 1 or 7.
Indeed an initial $10$ already drops, $110$ still expands,
$1100$ drops, and another 1 after $110$ would require three odd
inputs. Hence this distance detects the full missing power of 5.
At every other prime (6) suffices, since the displacement is a
difference of two distances. In either case, the four original
distances of a parent and its only child have denominator lcm $h$.

## 4. How often must the test succeed?

Let $L$ count leaves and $M$ vertices with at least two children.
Counting forest edges gives $M\le L-F$. Reserve each leaf as a
test by itself. The remaining vertices can be placed in $L+M$
chains, possibly empty. Start at each leaf or branching vertex and
follow parents as long as the next parent has only one child.
Include the starting vertex if it branches, omitting it if it was
a reserved leaf. These chains partition the remaining vertices.

Group each chain into consecutive pairs, ignoring at most one
leftover per chain. Including the reserved leaves, the number $A$
of tests satisfies
$$
 2A\ge2L+(J-L)-(L+M)=J-M,\qquad 3A\ge J+F.
$$
Each test uses either two or four shared distances and has
denominator lcm exactly $h$. No sibling interval is reused.
The time spans of different tests need not be disjoint.

For each prime dividing $h$, at least one of the distances in each
test carries its full power in $h$. Each odd start is used in at most
two sibling intervals. Thus the number of different starts witnessing
that power is at least
$$
                 A/2\ge (J+F)/6>s/15 .
$$
The next section doubles this bound by accounting for starts
used twice.

**Using only differences of distances.** Instead group each chain
into consecutive groups of four. By §3 at least one of the three
links inside each group has type $(2,3)$. Use the displacements of
that parent and child as one test, with denominator lcm exactly $h$
by (6). Including the reserved leaves gives $A'$ tests with
$$
 4A'\ge4L+(J-L)-3(L+M)=J-3M,\qquad 7A'\ge J+3F .
$$
Again no interval is reused. Each test recovers the full denominator
simultaneously at every prime using at most two displacements.

## 5. Counting distinct starts, including those used twice

Fix $p\mid h$. Mark an odd start if its shared distance has reduced
denominator divisible by $p^{v_p(h)}$. Write $Z$ for the number of
marks. Call an interval good if at least one endpoint is marked
and bad otherwise. A bad interval must have $p\mid D_A$ by (2),
since its displacement is a difference of the two distances.
Every leaf is good. A bad vertex with only one child has a good
child by §3.

Group the intervals by their immediate parent, putting the roots
in one extra group under a formal parent. Two intervals using the
same odd start touch at that endpoint and have the same parent.
Indeed a strict container of either interval contains the touching
point in its interior, so it must contain the other as well by
noncrossing. Thus a mark belongs to only one group.

In a group let $n$ count intervals, $g$ good intervals, $l$ leaves
and $z$ distinct marks. Always $g\le 2z$. When the parent is bad
with only one child, $g=1$ and $z\ge1$, so $g+1\le2z$.
Writing $G$ for the total number
of good intervals and $U$ for the number of bad parents with one
child, summation gives
$$
                              G+U\le2Z .
$$

We claim for each nonempty group that
$$
 l\le z+n-1-\mathbf1_{\{\text{bad parent with at least two children}\}}.
                                                                    \tag{7}
$$
The formal parent incurs no subtraction. Since each leaf needs
a mark, $l-z\le\lfloor n/2\rfloor$. This proves (7) except when a
bad parent has two leaf children supported by a single mark.

In that exceptional configuration the leaves must touch at the
mark. Their two outside endpoints are unmarked odd starts at the
same landing. So $p$ divides the defect of the two leaves taken
together, which is $-5$, $-11$ or $-17$ by their counts in §3.
But their parent has subtree size 3. By (4) its length is
$k=2d-3$, and its gain satisfies
$$
 3-d(2-\log_2 3)\le u<3-2d/5,\qquad 0<u<3/5.
$$
Thus $d=6$ or 7 (use $3^7>2^{11}$).
The parent defect is $-217$ or $-139$, each coprime to
$5\cdot11\cdot17$. This contradicts badness and proves (7).

The nonempty groups total $J-L+1$, including the formal parent,
and their sizes sum to $J$. Write $M_b$ for the number of bad
branching parents. Summing (7) yields $L\le Z+L-1-M_b$. Hence
$$
 J=G+U+M_b\le 3Z-1,\qquad
 \boxed{Z\ge(2s-N)/3>2s/15.}
$$
This proves the theorem. In particular, if at most $2s/15$ odd
starts have nonintegral shared distances, the whole cycle is
integral.

## 6. Two checks on the role of 5

Write $B(n,s)$ for the $n$ bits
$\lfloor(i+1)s/n\rfloor-\lfloor is/n\rfloor$, indexed from zero.
The examples below are rational cycles. The checker verifies their
least periods, minima and actual first drops using exact integers.

**Two displacements can both miss 5.** Take
$$
 w=1^{12}0^6\,110010\,B(30,19).
$$
Here $N=54$, $s=34$, $T=h=1337216809815415$ and the minimum
lies between 65 and 66. Positions are indexed from zero in $w$.

| Starts | Landing | $(d,k)$ between starts | Defect between starts |
|:---|---:|:---|---:|
| 0 and 22 | 24 | $(14,22)$ | $-588665$ |
| 1 and 18 | 22 | $(11,17)$ | $-46075$ |

The second interval is the only child of the first. Both
displacements have reduced denominator $h/5$. The distance from
position 18 to 22 has defect 7, and its denominator is $h$.

**All distances at a particular shared landing can miss 5.** Take
$$
 w=1^{14}0^8\,1^6 0^4\,B(49,31).
$$
Now $N=81$, $s=51$, $T=h=264157676153700583101605$, and the
minimum lies between 67 and 68. Position 32 receives exactly
the two odd starts at positions 0 and 22. Both distances have
reduced denominator $h/5$, and $5\Vert h$. Thus this entire
landing passes the test for integrality at 5 even though the
cycle itself fails it.

### Reproduction

From the project root run

~~~bash
python3 experiments/drop_determinant_obstruction.py
~~~

In addition to these two examples, the checker enumerates the 1,144
rotation classes with 17 odd steps whose halving counts are seven
1s and ten 2s. It checks all 6,864 sibling intervals in those cycles.
The finite calculations illustrate the proof and its exceptions.
The counting argument uses no enumeration of candidate periods.
