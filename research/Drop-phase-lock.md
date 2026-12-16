# Predicting the backward endpoint and the timing of phase changes

16 December 2026 · [Exact checker](../experiments/drop_phase_lock.py)
· [How far ahead to read](Drop-phase-lookahead.md) · [Joint rank](Drop-joint-rank.md) · [Auxiliary congruences](Drop-phase-moduli.md)

The two exterior recurrences can be given the **same multiplier**.
On a whole line this leads to a prediction with no backward iteration.
If the current complex block has input $u$, output $y$ and slope
$\lambda$, then for any of the three allowed orders in an integer cycle
$$
                 \boxed{y=2\lfloor\lambda u/2\rfloor+3.}       \tag{1}
$$
For standard order at all levels the prediction sharpens to
$y=\lfloor\lambda u\rfloor+3$ at nonterminal cuts. On paired stretches
one can even predict when $\lambda u$ changes which of $y-3,y-2$
is nearer. One transition occurs **every four or five pairs**, and
the transition back has at most one pair of timing uncertainty.
The arithmetic tests below also specify how to detect loss of
compatibility. There is no proof that a loss must occur in every line.

## 1. Hypotheses and common multiplier

Assume the [whole-line case of the tree theorem](Drop-spine-crt.md)
for a least nontrivial positive integer cycle. The halving cap is four
and no shared landing of odd starts receives two distances divisible by
two or two divisible by three. Every nonterminal node has exactly one
complex child. Use shortened words $O=11,A=110,S=1,H=1000,Z=SH$.
Writing $b$ for the simple count at a node, the left and right flanks
$L,R$ of a child are as follows.

| Order | $L$ | $R$ |
|---|---|---|
| Standard, $S$ last | $OA^p$ | $A^{b-p}Z$ |
| $S$ before the last simple child | $OA^p$ | $A^{b-p-1}SAH$ |
| $S$ immediately before the final complex child | $OA^b S$ | $H$ |

At a terminal node use $OA^b Z$ or $OA^{b-1}SAH$.
Number the cuts from 0 at the root. Use $n$ nodes, $s=2q$ ones,
$N=3q+n$ bits, $g=\log_2(9/8)$, $\delta=n-qg$, $z=2^{-\delta}$.
A subscript denotes depth. Write
$$
 u_{j+1}=\ell_j u_j+c_j,\qquad y_j=r_j y_{j+1}+f_j,\qquad
 P_0=1,\quad P_{j+1}=P_j\ell_j r_j,\qquad \lambda_j=z/P_j .
$$
Thus $\lambda_j$ is the slope of the unread word. With $V_j=P_jy_j$,
$$
 V_{j+1}=\ell_j(V_j-P_j f_j),\qquad
 V_j-zu_j=P_j d_j,\qquad d_j=y_j-\lambda_j u_j .
$$
Here $d_j$ is the **intercept of the actual unread word**. The
normalization makes the multipliers equal while retaining a
depth-dependent translation. Equivalently,
$$
                    d_j=r_j d_{j+1}+r_j\lambda_{j+1}c_j+f_j.   \tag{2}
$$
This is the [middle test](Drop-middle-interval.md) in intercept
coordinates. At a candidate integer, $d_j$ is the required intercept,
whose exact membership in the allowed finite set is the issue.

## 2. All proper slopes and all counts on an integer line

The bounds of [Drop-spine-crt](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
give $m>4096$, $\delta<11/m$, hence $z>.99$. Every block has actual
gain at least one, and its product of positive corrections is at most
$1/z$. Thus $\lambda_j\ge z$. The actual upper gain
$(9u_j+5)/(8u_j)$ includes the correction of the opening alone,
so $\lambda_j<9/8$. The [middle bound](Drop-middle-interval.md)
gives $0<d_j< (9/8)(5-4(8/9)^5)/.99<4$.

A proper block starts with 111, so $u_j\equiv7\bmod8$.
Its endpoint starts the parent's right flank, which begins with
110, 111 or 100. Thus $y_j\equiv3,7$ or $5\bmod8$, respectively.
The gain is strictly positive on a proper child. Therefore
$y_j-u_j\ge4$, and $d_j<4$ forces **$\lambda_j>1$ at every proper cut**.
This removes any exceptional initial range in the count formula.

Put $v=9/8$ and $G_b=v^{b+2}/2$. A block containing $i$ complex
nodes and $q_i$ tokens (half its odd count) has slope $v^{q_i}/2^i$.
Consequently
$$
 q_i=\lceil i/g\rceil\quad(1\le i<n),\qquad q_n=q=\lfloor n/g\rfloor .
$$
The root formula uses $0<\delta<g$. Equivalently the exposed count
is $Q_j=q-q_{n-j}=\lfloor(j-\delta)/g\rfloor$ for $1\le j<n$.
Every simple count is 3 or 4 since $G_2v<.99$ and $b\le4$.
The root cannot be terminal since
$0<\delta<11/4096$ would fail for $n=1$ and integral $q$.
The terminal slope lies in $(1,v)$ so its count is 4. In particular, for
$\eta=6-1/g$ and $\phi_j=\log_v\lambda_j$ we have
$$
 \phi_{j+1}=\{\phi_j-\eta\},\qquad
 b_{j+1}=3\ \Longleftrightarrow\ \phi_j<\eta                  \tag{3}
$$
at proper nonterminal cuts. Here $b_{j+1}$ describes the next exposed
layer. Braces take the fractional part. A proper slope at a cut
before a further proper child cannot equal the threshold because
the child slope would be 1. Formula (3) also holds on any stretch
with these strict slope bounds, regardless of integrality.

## 3. The interval fits between adjacent odd integers

We prove $1<d_j<3$ throughout the line. For the lower bound,
delete the complex child. Its slope exceeds 1 and its intercept
is positive, hence deletion decreases the intercept. All bare
words in the table with $b=3,4$ have intercept above 1 by direct
composition, including the two terminal orders used here.

For the upper bound move each $S$ to the last place before $H$,
keeping the placement among the other children. Passing $S$ across
a map $I(x)=\lambda x+d$ increases the intercept by
$(1+d-\lambda)/2$ before later scaling. This is positive for $A$
and for a complex child by the preceding bounds. Slopes do not
change. Thus the largest intercept is bounded by the standard family.

For the standard order use
$$
 X=u+5,\qquad Y=y+5,\qquad e=Y-\lambda X=d-5(\lambda-1).
$$
By direct composition, at a nonterminal node
$$
 e=15/4-(20/9)\lambda+t_{b-p} e_{\rm child},
 \qquad t_k=(9/32)v^k,\qquad \lambda_{\rm child}=\lambda/G_b . \tag{4}
$$
At a terminal node omit the child term. Every shifted intercept
is in $(0,5)$ by induction. At fixed slopes the lower extremum
uses $p=b$ and the upper uses $p=0$.

Here is a finite rational certificate for all remaining lengths.
For five successive counts $w=(b_1,\ldots,b_5)$ intersect
$[.99,v]$ with all $[.99 F_i,vF_i]$, $F_i=\prod_{k=1}^i G_{b_k}$.
Only six words have a nonempty open interval. Apply (4) from inside
out, bounding the tail by 0 and 5 and using the two extremal orders.
The resulting $d=e+5(\lambda-1)$ is affine in the outer slope, so
both endpoints suffice. The [checker](../experiments/drop_phase_lock.py)
verifies $2.01<d<2.994$. For two through five nodes, all counts
must be four since $G_4^5/v<.99$ and $G_4^5<v$. The same calculation
with zero tail and slope $G_4^i$ gives $2<d<3$. A single terminal
node has $1<d<2$. This proves (1) by oddness, and for a wholly
standard line gives the sharper nonterminal formula since $y$ is
an integer. The bounds use only the given slope conditions after
§2. They also apply to rational words with those slopes, for which
the rounding equalities need not hold.

## 4. An exact forward test for integer closure

Take a proposed line with the indicated counts and slope bounds.
Read the forward words from $u_0=m$, checking integral transitions
and the indicated bits. At each cut calculate $F_j$ by (1) in place
of $y_j$. These are odd integers. An endpoint of a complex block
is $1\bmod9$ if $S$ is last and $7\bmod9$ otherwise. Indeed $Z$
gives $5/32\equiv1$ and $H$ applied to a child endpoint
$1\bmod3$ gives $4/16\equiv7$. Write $h_j$ for this predicted residue.

Check $F_0=m$, $F_j\equiv h_j\bmod9$, and that the terminal
word sends its input exactly to $F_{n-1}$. For each right flank
$R_j(x)=(3^a x+C)/2^k$ require only
$$
                2^kF_j-C\equiv3^a h_{j+1}\pmod{3^{a+2}}.    \tag{5}
$$
These scalar tests and the forward conditions are necessary and
sufficient for the specified word to close integrally. To see
sufficiency, $w=R_j^{-1}(F_j)$ is an odd integer by (5) and the
first odd bit of $R_j$. Its difference from $F_{j+1}$ is divisible
by 18. Compare with the formal actual unread maps evaluated at
these same forward inputs. They and the predictions differ by
less than two, since both intercepts lie in $(1,3]$. Therefore
$$
       |w-F_{j+1}|<2/r_j+2\le 2/(3/16)+2<18 .
$$
So every right equality is forced. This gives the full return,
whose bit validity also follows by rotating its affine equation.
The test concerns the specified word. It does not assert a first-drop
geometry for an arbitrary proposed word absent the tree hypotheses.

**Standard orders admit an even smaller test.** Put $r=b-p$,
and use $F=\lfloor\lambda u\rfloor+3$ at nonterminal cuts, with
the exact terminal output at the bottom. At a layer the shifted
equations are
$$
 X'=9^p(9u+25)/2^{3p+2},\qquad
 Y'=8^{r+1}(4y+5)/9^{r+1}.
$$
At every entry $v_2(X)=2$ by 111, and $v_3(Y)=1$ by the last
$Z$. Thus the two independent placement predictions must agree.
$$
 p=(v_2(9u+25)-4)/3,\quad
 r=(v_3(4F+5)-3)/2,\quad
 \boxed{2v_2(9u+25)+3v_3(4F+5)=6b+17.}                       \tag{6}
$$
Require the extracted $p,r$ to be the prescribed nonnegative integers.
With the forward checks, root equality and an integral terminal
output $1\bmod9$, this replaces (5). In fact (6) gives an integral
inverse endpoint $w$ with $v_3(w+5)=1$. The next predicted
$F'$ is $1\bmod9$ by its own test or the terminal condition,
so $w-F'\equiv0$ or $-3\bmod9$.

To check that the residue determines the whole number, write
$d=D+t_r d'$ with
$$
 D=15/4-(20/9)\lambda+5(\lambda-1)-5t_r(\lambda/G_b-1).
$$
For every $b=3,4$, $0\le p\le b$, and both slope endpoints
of $[.99,v]\cap G_b[.99,v]$, the checker verifies
$0<(2-D)/t_r<(3-D)/t_r<6$. This persists in between by linearity.
The predicted intercept is in $(2,3]$ and hence
$0<w-\lambda' u'<6$. Since $1<F'-\lambda'u'\le3$,
$-3<w-F'<5$. The only possible difference is zero.
This proof of sufficiency does not assume that the candidate
already has a genuine integer backward path.

## 5. A reversal clock on paired stretches

Group successive standard placements into $(1,2)$ or $(2,1)$.
At the beginning of a pair, require at least six paired layers
(three whole pairs) still to read and proper slopes throughout.
Put $\rho=2\eta$, so $1/5<\rho<1/4$ by $G_4^8<v<G_4^9$.
The phase advances by $-\rho$ modulo one per pair. Measure
which side of $y-5/2$ contains $\lambda u$. Equivalently, use
the sign of $d-5/2$. For integer endpoints this distinguishes
the two nearest-integer choices $y-2$ and $y-3$.

| Phase at the pair start | Consequence |
|---|---|
| $0<\phi<\rho$ | $d<2.474$, nearest is $y-2$ |
| $\rho<\phi<2\rho$ | Timing can depend on placements |
| $2\rho<\phi<1$ | $d>2.517$, nearest is $y-3$ |
| $\rho<\phi<3\rho/2$, first pair $(1,2)$ | $d>2.511$ |
| $\rho<\phi<3\rho/2$, first pair $(2,1)$ | $d<2.488$ |

For verification, in the six-level calculation use $[1,v]$,
splitting at $G_4^2,G_4^3,G_4^4$. The two-level tail multiplier
in (4) is the same for both placements, so $(2,1)$ minimizes
and $(1,2)$ maximizes each pair contribution, by positivity of
the second translation. Use those extremes after any prescribed
first pair. The bounds are strict rational comparisons. A tie
at $5/2$ in an actual unread intercept is impossible because its
numerator over its power-of-two denominator is odd and the
denominator exceeds two.

Every visit to $(0,\rho)$ is followed by a jump to $(1-\rho,1)$.
Successive visits are separated by four or five pairs, by subtracting
$\rho$ until the next wrap. Between jumps the decreasing phase visits
$(\rho,2\rho)$ exactly once, just before the next low visit.
Thus each complete interval has one forced negative-to-positive
crossing and exactly one positive-to-negative crossing. The latter
can shift by one pair. The table shows that counts alone cannot
remove this ambiguity. Direct composition at 113 nodes produces
both timings for the same counts in the checker. These are tests
of offsets, not examples of integer cycles.

**Reading both phases in lockstep.** Suppose also the immediately
preceding layer is standard with $p\in\{1,2\}$. At our pair start,
$u$ follows an $A$ and begins with $OA11$, while $y$ follows $AZ$
and begins with 110110 (at least one $A$ before the next $Z$).
The short affine maps give
$
 u\equiv111\pmod{128},\quad u\equiv4\pmod9,\qquad
 y\equiv59\pmod{64},\quad y\equiv19\pmod{81}.
$
Thus $u\equiv751\bmod1152$, $y\equiv3259\bmod5184$.
Using real fractional parts define
$
 B=5184\{\lambda u/5184\},\qquad T=1152\{y/(1152\lambda)\}.
$
Here $\lambda u$ is dyadic and $y/\lambda$ has a power of
three as denominator before reduction by the two fixed moduli.
There is no wrap since $2<d<3$. Precisely,
$
                 3259-B=d=\lambda(T-751).
$
Hence the two readings cross $3256.5$ and $751+2.5/\lambda$
simultaneously in opposite directions. The tests refer to actual
integer endpoints. Using ordinary fractional parts of arbitrary
rational endpoints in these identities would be invalid.

The [lookahead theorem](Drop-phase-lookahead.md) bounds how often a
finite placement prefix leaves the timing undecided, and proves that
no fixed prefix works at every phase even on open integer paths.

## 6. A second, rarer crossing in shifted coordinates

At proper cuts of a wholly standard line, $y\equiv1\bmod9$ and the parent's next
word starts 110, so $y\equiv19\bmod72$. For the shifted variable
$\lambda(u+5)$ the natural comparison point is $y+3$. The sign
of $\lambda(u+5)-(y+3)$ is the sign of $2-e$.

With seven complete pairs ahead, (4) gives $2.008<e<2.389$
at pair starts. At the second layer of a pair with at least 17
paired layers ahead it gives $1.983<e<2.420$. In both cases
$$
 \operatorname{round}(\lambda(u+5))=y+3\equiv22\pmod{72}
$$
for integer boundaries. For a positive crossing the next three
placements must be $2,2,1$, i.e. a transition $(1,2)\to(2,1)$.
Indeed an initial 1 gives $e>2.075$ and $2,1,2$ gives $e>2.004$.
For $2,2,1$ the following bounds apply:

* $\lambda\le1.1202$ rules out the crossing.
* $\lambda\ge1.1213$ forces it.

In the intervening strip, the test leaves the sign to the deeper
placements. All these inequalities use the same interval calculation
with 14 layers after the specified prefix, retaining $e$ instead of
$d$. The clock is on second layers only. In increasing order of
starting slope, the possible first returns to $(1.1202,v)$ take
**26, 148, 122 layers**. For $(1.1213,v)$ the list is **26, 174, 148**.
These are gaps between opportunities. A missing placement transition
can skip any opportunity.

For a direct verification take each even $k$ through 174 and
intersect the eligible interval $(a,v)$ with
$(a G_4^k/v^i,vG_4^k/v^i)$ for $0\le i\le k$. This is exactly
the rotation condition for a return in $k$ layers. Remove points
already covered by earlier returns. The checker verifies exhaustion
and the listed ordered gaps. Endpoint equalities at the thresholds
are impossible for the proper slopes, which are powers of three
over powers of two. Returns are asserted only while the required
line continues.

## Scope

The [checker](../experiments/drop_phase_lock.py) uses rational endpoints,
2,000 short open integer paths covering all orders, and two long
same-count words. Run `python3 experiments/drop_phase_lock.py`.
The phase law is necessary throughout the specified integer family.
The scalar tests are equivalent to exact closure with the stated
boundary conditions. A proof that some test must always fail is
still missing. In particular, the [rank calculation](Drop-joint-rank.md)
shows why synchronization does not itself supply a short polynomial
relation between the two sequences.
