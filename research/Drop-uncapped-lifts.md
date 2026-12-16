# Arbitrarily many zero lifts in a relaxed exterior test

16 December 2026 · [Compressed witnesses](../experiments/drop_uncapped_lifts.py)
· [Interval and spacing](Drop-middle-interval.md)

Here is a limitation of using both maps and the real interval.
Allow one unbounded closing exponent at the root and drop the
shared-three avoidance rule there. Below it use only ordinary
single-line layers with $S$ last and $p=0$. For every $J\ge1$
there are exteriors on which **all $J$ successive paired lifts are
zero**, even though the lattice already gives uniqueness at the
first cut. One fixed pair of total counts works at every cut for
the relaxed interval $5z/9<zB<K$, $K=5-4(8/9)^5$.

The test requires integral exterior maps at the candidate minimum,
inner log slopes in $(0,g)$, actual boundary log gains there too,
and the indicated bounds on the required offset. It does **not**
require the innermost word to realize that offset. This is neither
an integer nor a rational cycle construction. It does not obstruct
a bound using the full avoidance hypotheses or a cap of four.

## Exterior

Use $\alpha=\log_2 3$, $\beta=\alpha-1$, $g=2\beta-1$.
Take an arbitrarily large odd $L$, put $H_e=10^{e-1}$ and form
$$
 O S^{L-2J-2}\ I_0\ S^{2J} H_e,\qquad
 I_{j-1}=O I_j A^{b_j} S H\quad(1\le j\le J).
$$
Here $O=11$, $A=110$, $S=1$, $H=1000$. Put
$Q_j=\lfloor j/g+1/2\rfloor$ and $b_j=Q_j-Q_{j-1}-2\in\{3,4\}$.
At cut $j$ the negative log slope of the exterior is
$$
 d_j=e-\alpha-L\beta+j-Q_j g .
$$
If $d_0$ is sufficiently close to $g/2$, all $d_j$ are strictly
between zero and $g$, uniformly away from the endpoints for fixed
$J$. This follows from irrationality and the nearest integer rule.

Use $m=2^{L+2}-1$. The entire left side at the last cut consists
of $L$ ones, so the forward tests hold by
$S^i(m)+1=3^i2^{L+2-i}$. Already at cut zero the modulus is
$2^{L-2J}3^{2J+1}>m$. Thus it suffices to satisfy the right
test at the final cut to make $m$ the least representative throughout.

Write the suffix before $H_e$ at that cut as
$W(x)=(3^D x+c)/a$, with $D$ ones. Require
$$
 2^e m\equiv 1+3W(1)\pmod {3^{D+1}}.                       \tag{1}
$$
This makes the backward input $y_J$ integral and $1\bmod3$:
subtract the equation at 1 and multiply by $a/3^{D+1}$.
All intermediate backward divisions are exact by reducing the
integer affine equation modulo three and iterating backwards.
Likewise integral forward endpoints enforce the bit word by
successive reduction modulo two.

Put $P=2\cdot3^D$ and take $L=Pk-1$, making $m\equiv1$ in (1).
Two generates the units modulo $3^{D+1}$, since
$v_3(4^{3^i}-1)=i+1$ by cubing. Thus (1) fixes $e=e_0+Ph$.
Now $d_0=e_0-1+P(h-k\beta)$, dense by irrational rotation even
for arbitrarily large $k$. We can impose all the slope margins.
The checker independently verifies (1) and the margins for
$J=1,4,12$ with modular powers and rational log enclosures.
For example at $J=1$ it gives $L=233331154609954337$ and
$e=136489975696793620$. The large powers defining $m$ need never
be expanded.

## One set of counts for all the intervals

Let $u_j,y_j$ be the forward and backward boundaries. At every cut
$y_j/u_j=2^{d_j}(1+O_J(1/m))$. Indeed the forward normalized
offset is below one, and the suffix output offset is bounded
for fixed $J$ (only the final division grows). Thus actual boundary
gains satisfy the same strict inequalities for large $L$.

Select an inner slope $\lambda_J$ such that
$$
                  1< B_J=y_J/\lambda_J-u_J < 3/2.
$$
This open interval of slopes lies inside $(1,9/8)$ for large $L$.
It contains $2^{q'g-n'}$ with arbitrarily large positive $n'$
and $q'=\lceil n'/g\rceil$, by irrational rotation. These are
realizable **counts** of a line with $n'$ complex nodes: use
successive ceiling differences minus two simple children, starting
at the innermost node. No assertion about its actual offset follows.

Propagate the formal middle map $\lambda_J(x+B_J)$ outwards.
The total slope $z=2^{-d_J}\lambda_J<1$ since the resulting map
fixes $m$ and its additive constant is positive. In fact
$1-z=\Theta_J(1/m)$: the prefix offset transported to the end is
$z(1-2^{-L})$, the inner contribution is $zB_J/(3/2)^L$ and the
suffix offset stays bounded. The total odd count $s$ is even
because $L$ is odd, the root owns $L+1$ odd steps, and all inner
layers have even counts. Hence the exact drift has the form
$N-s\alpha=(N-3q)-qg$ for $q=s/2$ (the first term need not count
complex nodes at this root).

All intermediate slopes $\lambda_j=z2^{d_j}$ are then in $(1,9/8)$.
With $R=A^{b_j}SH$ the normalized offsets satisfy
$$
 B_{j-1}=5/9+(4/9)(B_j+B_R/\lambda_j),\qquad
 B_R=5(1-(8/9)^{b_j+1}).
$$
The interval $(5/9,K)$ is invariant under this recursion by
substitution at $b_j=4$. Thus the same counts and minimum pass
each scaled interval. At the first cut $3^{L+1}(1-z)$ tends to
infinity and each subsequent paired cut increases it. Even
uniqueness plus these zero lifts leaves the missing offset unresolved.

The long root run is essential to this argument. It supplies
arbitrarily many left bits, and the adjustable last exponent
supplies the ternary congruence. In particular the many single
children need not respect the three test: their outputs all have
residue $-1$ and a dyadic band with matching destination can
contain two. No analogous freedom has been established for a
capped root.
