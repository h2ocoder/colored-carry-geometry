# After the minimum stops changing

[Two-sided residues](Drop-spine-crt.md) ·
[The missing middle](Drop-middle-interval.md) ·
[Why pairwise spacing alone has limits](Drop-spine-spacing.md)

Reading more of a proposed cycle from both ends restricts its
minimum to smaller and smaller residue classes. Once the modulus
exceeds the minimum, the least representative is the minimum itself.
All further extensions then have to add zero multiples of the old
modulus. We call these **zero lifts**.

Can a single rule keep choosing the next placement by looking at
a short stretch of the numbers of simple blocks? The answer is no
on a sufficiently long line of nested blocks. At two positions the
nearby counts must be identical but the placements must differ.
The result allows the rule to be chosen separately for each cycle.

## 1. Assumptions and results

Take a nontrivial positive integer cycle of the shortened Collatz
map with minimum $m\ge4096$ and $s$ odd inputs in its least period.
Assume no shared first-drop landing of odd starts has two incoming
distances divisible by 2 or two divisible by 3. Assume at most four
halvings between consecutive odd inputs.

Use the [block decomposition](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
and number levels from 1 at the root. While each level has one
complex child, let $b_j$ be the number of its simple children.
A **placement** specifies the order of the simple children, the
complex child and the single rising step. In particular it
distinguishes the last and penultimate positions of the rising step.
A rule of radius $w$ assigns a placement as a function of
$(b_{j-w},\ldots,b_{j+w})$, using the same function at all
indices under consideration.

**Theorem.** The following conclusions hold for sufficiently
large $m$. All logarithms below are binary unless specified.

* Put $D=\lceil\log_2m\rceil$. If the line reaches depth $D$,
  then within the next $O(D^{40})$ levels either it ends or branches, or two levels
  have identical windows of radius $D$ and different placements.
  Both windows lie entirely beyond depth $D$, where every lift is
  zero. In particular a rule using any fixed radius cannot carry
  these zero lifts indefinitely.
* If the whole tree is a line, then two levels with different
  placements have identical windows of radius $\gg s^{1/40}$
  in the region of zero lifts.

The exponent 40 uses the elementary two-sided bound below.
These are restrictions on the structure of a possible continuation.
They give no upper bound on the number of zero lifts when the
placements can vary freely.

## 2. A joint spacing estimate for two repeated stretches

Use shortened bits $O=11$, $A=110$, $S=1$, $H=1000$.
The as-yet unexposed complex block at depth $j$ starts at $u_j$
and ends at $y_j$, where $u_0=y_0=m$. Put
$$
 \alpha=\log_2 3,\qquad g=2\alpha-3,\qquad
 Q_j=2j+\sum_{t=1}^j b_t .
$$
The exterior of one level consists of a left piece $O A^p S^e$
and a right piece in forward order as follows.

| Order | $e$ | Right piece |
|:---|---:|:---|
| $S$ last | 0 | $A^{b-p}S H$ |
| $S$ before a final simple child | 0 | $A^{b-p-1} S A H$ |
| $S$ just before the final complex child | 1 | $H$, with $p=b$ |

The left pieces concatenate in level order, the right pieces in
reverse level order. If their accumulated left bit count is $k$
and right odd count is $d$, integrality gives the minimum modulo
$2^k3^d$. Thus after depth $D$ this modulus exceeds $m$ since
each left piece already has at least two bits.

With $u_j,y_j$ fixed, the two ends together determine the next
placement if $b_{j+1}$ is known. On the left, after the opening,
each $A$ begins with $110$. The first three bits after the run
of $A$ are $111$, either the start of a complex child or $S$
followed by that child. Hence the forward decisions determine
$p$. On the right, the input to $H$ is $(16y_j-1)/3$. Its
residue modulo three is $-1$ if $S$ is last and $+1$ otherwise,
because every other child ends with an even exponent.
Together these distinguish all three rows. This uses a few bits
inside the next block, so it does not assert uniqueness when
only the current outer layer has been read.

The [exterior estimates](Drop-spine-crt.md#2-why-the-outer-counts-are-forced)
give, for every positive depth reached along a single line,
$$
 0<j-gQ_j<g+12/m,\qquad
 u_{j+1}>(9/4)u_j,\qquad u_j\le y_j<(9u_j+5)/8<2u_j .          \tag{1}
$$
In particular both sequences increase strictly. The total additive
log correction on the exposed part is below $11/m$. Summing the
log slopes of the left pieces gives
$$
 \log_2(u_j/m)
 \le (2\alpha-2)j+g(Q_j-2j)+(\alpha-1)j+11/m
 \le (4-\alpha)j+11/m .                                       \tag{2}
$$
The estimates use no restriction on deeper branching.

Suppose two stretches of $L$ levels start after depths $i<j$
and have identical counts and placements at each level. Write $k$
for the left bit count and $d$ for the right odd count of one
stretch. The same left word starts at $u_i,u_j$, and the same
right word **ends** at $y_i,y_j$. Subtract the affine equations.
The first pair of starts differs by a multiple of $2^k$, the second
pair of endpoints by a multiple of $3^d$. Thus
$$
 2^k3^d\le(u_j-u_i)(y_j-y_i)<2u_j^2 .                          \tag{3}
$$
This uses both sides of the overlap, without assuming any common
decisions inside the unexposed block.

From the table a level contributes to $k+\alpha d$ at least
$$
 2+3p+e+\alpha(2+2b-2p-e)
 \ \ge\ 3(b+2)+\alpha-3 ,
$$
where the minimum is at $p=b,e=1$. Summing and using (1),
$$
 k+\alpha d\ge3(Q_{i+L}-Q_i)+(\alpha-3)L
       >(3/g+\alpha-3)L-6 .
$$
Indeed $Q_{i+L}-Q_i>L/g-2$. Combining with (2) and (3) gives
$$
 \boxed{L<0.30j+0.124\log_2m+0.5.}                             \tag{4}
$$
For the constants one may substitute $19/12<\alpha<317/200$
and $g<17/100$, from $3^{12}>2^{19}$ and $3^{200}<2^{317}$.
In particular $3/g+\alpha-3>16.23$.

## 3. A repeated window forced by the counts

Write $\theta=1/g$. The
[elementary two-sided estimate](Drop-free-excursions.md#1-an-elementary-two-sided-bound)
gives, for positive integers $a$ and integers $b$,
$|a\alpha-b|\gg a^{-40}$. In particular
$$
 \|q\theta\|\gg q^{-40},\qquad
 j-g\lfloor j/g\rfloor\gg j^{-40}.                            \tag{5}
$$
For the first inequality use the integer $p$ nearest $q/g$ and
multiply the error by $g$ to obtain $|2p\alpha-(3p+q)|$.
The second uses $p=\lfloor j/g\rfloor$ in the same way.
Successive continued fraction denominators $q,q'$ of $\theta$
therefore satisfy $q'\ll q^{40}$, since $\|q\theta\|<1/q'$.

Here is the window argument used twice below. Suppose that for
$D_0\le j\le D_0+2q$ we have
$$
                Q_j=\lfloor j\theta+c\rfloor                  \tag{6}
$$
for a common real $c$, and $q$ is a large convergent denominator
of $\theta$. Assume $D_0\le q/100$ and $\log_2m\le q/100$.
Put $w=\lfloor q/100\rfloor$.

If $p/q$ is the convergent, the difference $Q_{j+q}-Q_j$ equals
$p$ except when $\{j\theta+c\}$ belongs to one interval of length
$|q\theta-p|$ at an end of $[0,1)$. Among the $q$ indices
$D_0,\ldots,D_0+q-1$ at most one is exceptional. Indeed
$\|a\theta\|>|q\theta-p|$ for $0<a<q$. To see this, represent
the vector of $a$ and its nearest numerator in the lattice basis
given by this convergent and the next one. Since both denominators
are at least $q$, the coefficients are nonzero and of opposite
sign. The two approximation errors have opposite signs as well,
so their magnitudes add.

It follows that at least $(q-1)/2$ consecutive indices have
constant difference $p$. Choose a longest such run, starting
no later than $D_0+q/2$. By differencing, $b_j=Q_j-Q_{j-1}-2$
and $b_{j+q}$ agree on at least $(q-1)/2-1$ successive levels.
Trim $w$ levels off each end. The remaining run has length
$L\ge0.47q$ for large $q$, and each position has the same
radius-$w$ count window as its translate by $q$.

If all those paired placements also agreed, (4) would apply
with the later starting depth $j\le D_0+1.5q+w\le1.53q$.
This would give
$$
       0.47q\le L < (0.30\cdot1.53+0.124/100)q+0.5 ,
$$
a contradiction. Thus some equal windows must have different
placements.

## 4. Applying the window argument

**Near the minimum.** Take $D_0=D$ and choose the first
convergent denominator $q\ge100D$. By (5), $q\ll D^{40}$.
If the line continues through $D+2q$ levels, then
$j-\lfloor j/g\rfloor g\gg (D+2q)^{-40}>12/m$
uniformly for $1\le j\le D+2q$ once $m$ is sufficiently large.
Equation (1) forces $Q_j=\lfloor j/g\rfloor$ throughout that
range. Thus (6) holds with $c=0$. The two count windows of §3
have radius at least $D$ and lie in the zero lifts. Restricting
them to radius $D$ preserves equality.

**On a whole line.** Write $n$ for its number of complex nodes
and $\delta=N-s\alpha$ for the total log correction, where $N$
counts shortened steps. We have $s\le12n$ since each level owns
at most twelve odd inputs. For $j<n$ the uncorrected log slope
of the remaining complex block equals
$$
                     F_j=j-gQ_j-\delta .
$$
It is less than $g$ because (1) bounds its actual log gain by
$g$ plus the correction at its own opening, and that correction
is among the terms subtracted to get $F_j$.

Take $D_0=\lceil80\log_2 s\rceil$. This exceeds $D$ by the
[elementary minimum bound](Drop-elementary-period.md).
For $D_0\le j<n$, all inputs of the remaining block are at
least $u_j\ge(9/4)^j m$. Its total additive log correction
is at most $s/(3u_j\ln 2)=O(s^{-79})$. Meanwhile (5)'s
underlying log estimate gives $|F_j|\gg s^{-40}$ because the
block has at least one odd input and at most $s$. Its actual
gain is positive. Therefore $0<F_j<g$ for all sufficiently
large $s$ in that depth range, and
$$
                        Q_j=\lfloor(j-\delta)/g\rfloor .
$$

Choose the largest convergent denominator $q\le n/3$.
By (5) the next denominator is $O(q^{40})$, so $q\gg s^{1/40}$.
Consequently $D_0<q/100$ and $D_0+2q<n$ for large $s$.
Apply §3 with $c=-\delta/g$. This proves the second conclusion.

The argument identifies a necessary failure of every short local
rule. A sequence making different placement choices despite identical
nearby counts is still possible. The estimates do not exclude all
single-line integer cycles.
