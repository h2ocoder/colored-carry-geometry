# Arithmetic tensor geometry of Collatz observations

15 December 2026. This is a first application to the existing positive shortened Collatz map, not an application of the claimed Riemann hypothesis proof itself. The new external input is the December 11, 2026 preprint [Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026), in particular its theorem "Planar spectral functionals and the two-error bound" and the following corollary. See also [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/tree/main/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026) for the more general local-global framework. The preprints are recent and this note does not independently establish their theorems or the ERH announcement.

## 1. Three independently recoverable observations

Let $x_0,\ldots,x_{n-1}$ be distinct positive integer inputs, with terminal output $x_n$, and choose a set $I$ of $V$ indices at which $x_i\le H$ for some integer $H\ge2$. Fix a future window of length $l=\lceil\log_2 H\rceil$, and a past window of length $d$, both fully contained in the segment. Assume every chosen past window contains at least $s=\lceil\log_3 H\rceil$ odd steps. Let $m\ge5$ be coprime to $6$. The observations at $i$ are

* $u_i$: the length-$l$ parity word starting at $i$;
* $v_i$: the length-$d$ parity word ending just before $i$;
* $w_i=(x_i,x_{i+1},\ldots,x_{i+l})\bmod m$: the actual prime-modulus trace, including both endpoints.

Both $u$ and $v$ are separately injective on $I$. For $u$, equal words force the start difference to be divisible by $2^l$. For $v$, equal words force the endpoint difference to be divisible by $3^s$ by the affine identity. A nonzero difference between two of the states at most $H$ is smaller than both moduli. No independence has been used.

For a fixed observed trace $w$, an adjacent residue pair specifies the parity bit unless $m\mid2x_j+1$, as in [Prime-cuts](Prime-cuts.md). Let $b(w)$ count these blind positions in the $l$ steps. Since their locations are determined by $w$, only $2^{b(w)}$ parity words can occur in the fiber, and dyadic injectivity implies there are at most that many selected indices. If $b(w)\le B$ for all selected traces, there are at least $M=\lceil V/2^B\rceil$ distinct traces. More generally use the actual number $M$ of different trace labels, which may be much larger than this bound.

Place the three observation factors at vertices of a unit equilateral triangle. Define the integer tensor
\[
 \mathcal T_I=\sum_{i\in I} e_{u_i}\otimes e_{v_i}\otimes e_{w_i}.
\]
Choose one index per distinct trace. Coordinate maps on the first two factors retain precisely these indices and label them consistently; a coordinate map on the third relabels their traces. The resulting tensor is the shared-index diagonal $D_M=\sum_{j=1}^M e_j\otimes e_j\otimes e_j$. This is a tensor restriction, with each map acting on its own factor. There is no assumption that $V$ is large or that $m$ distinguishes every branch.

By the cited planar spectral functional theorem, each compatible functional has value $\frac32\log_2 M$ on $D_M$. Monotonicity under tensor restrictions implies the same lower bound on $\mathcal T_I$. (For the exact bound alone, the three cut ranks also suffice via summation; arithmetic tensor geometry contributes the joint real/modular stability below.)

## 2. How to use the stability theorem

Suppose a proposed representation of these three observations, after the coordinate restriction just specified, has the form
\[
 D_M=Z+G+L,\qquad Z\in 2^{-b}\mathbb Z^{M\times M\times M},
 \quad G\in 2^q\mathbb Z^{M\times M\times M}.
\]
Here $b\ge0,q\ge1$ are integers, and $L$ is a small Euclidean error, unrelated to the earlier notation for a cycle minimum. Let $\alpha=\log_2(1+3\|L\|_F/\sqrt M)$, $\beta=b/(b+q)$, and $\gamma=\alpha+\beta<1$. Let $Z$ be a sum of $K$ restrictions of wire products, each with total weighted wire length at most $W$. A wire joining two of the vertices with index dimension $A$ costs $\log_2 A$, and independent wire costs add. The preprint's direct-sum estimate bounds $\mathcal P(Z)\le W+\frac32\log_2 K$. Its two-error theorem with $\operatorname{diam}=1,\Delta=3/2,D_Y=M^3$ gives
\[
 W\ge\frac32\log_2 M-\frac{3\gamma\log_2 M+\frac32\log_2 3}{1-\gamma}
                   -\frac32\log_2 K.
\]
If the approximation is constructed on the original tensor, the coordinate restriction is integral and cannot increase the Frobenius error. For a nontrivial application one must control the error relative to $\sqrt M$, not merely relative to $\sqrt V$.

Thus a subpolynomial sum count, with vanishing normalized Euclidean error and denominator bits negligible relative to congruence bits, requires $W\ge(3/2-o(1))\log_2 M$ as $M\to\infty$. This specializes the published finite theorem to a growing diagonal dimension, so no assumption is made that our orbit tensor literally equals a fixed tensor raised to many copies.

**What remains to prove:** the existence of an independently constructed low-wire-cost representation of a long fixed-seed path or hypothetical cycle, with the stated errors and enough distinct observation labels. Merely writing down a transition tensor network does not prove low wire cost: its intermediate indices may already encode the entire orbit. Nor can one identify a residue modulus $m$ with the divisibility modulus $2^q$ of the external theorem. Their roles are different.

## 3. Controlling the modular trace fiber geometrically

The new Lean module [ShellCrossing.lean](../lean/ColoredCarry/ShellCrossing.lean) proves the integral shell rule and the following finite bound. Let $z_j=2x_j+1$. If $m\mid z_i,z_{i+t}$ and $z_{i+1},\ldots,z_{i+t}\ge F>0$, then
\[
 2mF\le t\,2^t z_{i+t}.
\]
Indeed $2z_{j+1}=3^{a_j}z_j+1$ gives $2^tz_{i+t}=3^{S}z_i+C$ with positive integer $C$ divisible by $m$. Expanding the positive carry and dividing by $2^tz_{i+t}$ shows
\[
 \frac C{2^tz_{i+t}}\le\frac12\sum_{j=1}^t\frac1{z_{i+j}}
 \le\frac t{2F}.
\]
The first inequality follows by bounding each later multiplicative product by the corresponding full affine ratio, using positivity.

For an observed length-$l$ window with $z_{\max}/z_{\min}\le R$ every gap $t$ between blind positions satisfies $m\le(t/2)2^tR$. In particular, if $g=\log_2 m-\log_2(lR/2)>0$, distinct blind positions must be at least $g$ steps apart, so $b(w)\le 1+\lfloor(l-1)/g\rfloor$. The cutoff can also be evaluated exactly using integer powers and the minimum admissible $t$. A common shell $[h,3h)$ gives $R<3$. If the intervening states cross upward $U$ times, one can take a ratio bound $R\le3^{1+U}$ for the terminal gap relative to its minimum, even when the initial state was higher. Thus each shared prime observation can be charged to the actual geometric walk. The coprime modulus can be a product of primes; one common trace then tests their joint residue information, not independent marginal probabilities.

The tests in [tensor_observations.py](../experiments/tensor_observations.py) check both injective projections, all trace fibers, the actual diagonal restriction and the finite spacing inequality.

## 4. Relation to the phase law and the Riemann hypothesis approach

The [joint phase law](Shell-residue-law.md) supplies another route to comparing the archimedean and prime-adic information. Under the hypothesis of sublinear shell crossings, every fixed modulus coprime to six is asymptotically uniform independently of the phase, while powers of two and three retain a rigid common phase code. This is a special dynamical result for Collatz. It says nothing about independent samples at different times or moduli growing without a proven error estimate.

The ERH approach described in the December release uses a local-global tensor inequality to compare a prime-counting excess to an upper bound on a tensor. For Collatz a useful target is an upper bound on the wire cost or adelic height of the orbit observation tensor that is independently forced by arithmetic. In particular, the finite divisibility relation and the actual height restrictions should constrain many primes simultaneously. The external tensor theorem offers a robust lower bound on information that must be communicated among the three observations. A contradiction needs a matching upper bound. We have no such bound yet, and neither Collatz problem is resolved.

Executed on 4,300 distinct-input paths, 81,890 observation instances, 1,259,165 selected rows, 1,254,028 trace fibers and diagonal entries, largest diagonal 83, and 400,201 blind-gap bounds. All assertions passed. Finite checks are not a verification of the external tensor theorem or an asymptotic Collatz result.
