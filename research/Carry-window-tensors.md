# Binary carries as a test for Collatz returns

21 December 2026 · [Lean proof](../lean/ColoredCarry/CarryWindow.lean) · [Entry time](../lean/ColoredCarry/ReturnTime.lean) · [Calculator](../experiments/carry_window.py) · [Checks](../experiments/check_carry_window.py) · [Results](../experiments/carry_window_results.json)

**The finite result.** Record the input bits and incoming addition carries at each step of one positive integer orbit. Stack consecutive, overlapping windows of these records into a matrix with $k+1$ columns. After $k(k+3)/2$ steps, a column dependence **over any field** forces the state at time $k$ to lie on a cycle. In particular a nonrepeating orbit has full column rank simultaneously modulo every prime. This implication is formalized in Lean.

**The tensor result.** Record each delay twice on a unit triangle, with the two-step difference of its observations at the third site. Write $R=k+1$ and let $k$ grow. Even allowing a different integral model of this tensor modulo two at each length, the minimum aggregate wire cost has three possible growth rates.

| Fate of the positive start $m$ | Cost in bits, for all large $k$ |
|---|---:|
| Reaches $1\leftrightarrow2$ | $O_m(1)$ |
| Enters any other cycle | $\log_2 R+O_m(1)$ |
| Never repeats | exactly $\tfrac32\log_2 R$ |

The table uses at least $(k+2)(k+5)/2$ shortened steps. The first two rows give upper bounds by explicit constructions. The lower bounds include models with arbitrary multiples of the modulus off the diagonal. The exact table has an elementary proof as well as an arithmetic tensor geometry proof. The latter also handles simultaneous divisibility and small **real** errors.

**What remains open.** An independently derived upper bound strictly below the last row, even just along an unbounded sequence of widths, would imply boundedness. Ruling out other cycles needs more. The middle row already has a simple obstruction from a matrix flattening. None of the lower bounds supplies a universal upper bound. This is a proof strategy and a set of necessary conditions.

## 1. The record and its local equations

The [earlier tensor](Tensor-normal-form.md) with two injective labels remembers only trace multiplicities under coordinate permutations. The [transition tensor](Transition-tensor.md) retains counts of local moves. Here each column contains a shifted copy of the **same ordered computation**, so a relation among columns must hold at every bit position and every time origin with identical coefficients.

Use shortened steps $x_{t+1}=(3^{a_t}x_t+a_t)/2$, $a_t=x_t\bmod2$, with $x_0=m$. Fix $N$ steps, including $x_N$, and choose any $L\ge1$ with $0\le x_t<2^L$ for $0\le t\le N$. At a given time suppress $t$, use primes for the next state and write

$$
 b_j=\lfloor x/2^j\rfloor\bmod2,\quad a=b_0,\qquad
 c_j=\lfloor x'/2^j\rfloor-\lfloor x/2^{j+1}\rfloor-a\lfloor x/2^j\rfloor .
$$

These are the bits of $x$ and the incoming carries in $x'=\lfloor x/2\rfloor+a x+a$. In particular $c_0=a$. The record $d_t$ is the $2L$-vector of $b_j,c_j$ for $0\le j<L$. Computing $c_j$ needs only bits of the current input. At a step inside the window $b_L=c_L=0$. At time $N$ we make no assertion about the true outgoing overflow. The $L$ stored carries there are still well-defined.

Put $B=b_{j+1}$, $C=c_j$, $C'=c_{j+1}$, $v=b'_j$. Here $C'$ denotes the next **position** in the current addition. Set $z=v+2C'-B-C$. The two checks are

$$
 z=a b_j,\qquad C'-2CC'=Bz-C(B+z).                          \tag{1}
$$

The first says that $v+2C'$ is the sum of three bits $B,a b_j,C$. It proves inductively that every $c_j$ is a bit. The second is the majority gate for these three inputs. With $C=0$ it gives $C'=Bz$. With $C=1$ it gives $C'=B+z-Bz$. In either case the coefficient $1-2C$ is a unit in **every** field. This deals with the ambiguity of the first equation alone in characteristics two and three. The conditional addend $z$ is a *linear combination of observations* when used in the second equation. Both tests have degree at most two and no constant term.

For example $x=7$ gives $x'=11$. In increasing bit order at width four, $b=(1,1,1,0)$ and $c=(1,1,1,1)$. At position one the three inputs have sum three, the output bit is one and the outgoing carry is one. Modulo three the sum alone would also allow two zero outputs.

## 2. From a finite rank defect to a repeat

Put $B(k)=k(k+3)/2$, and let

$$
 A_{(i,u),j}=d_{i+j,u},\qquad 0\le i\le N-k,\quad 0\le j\le k .
$$

Here $u$ ranges over all bit and carry positions. Rank refers to this **matrix** over the stated field.

**Theorem.** For $N\ge B(k)$, if $\operatorname{rank}A<k+1$ over a field $K$, there exists $p>0$ with $x_{k+p}=x_k$. Every later state still fits in the original $L$ bits. The period $p$ need not be at most $k$.

**Proof.** Let $r\le k$ be the index of the first dependent column, starting at zero. It specifies a common homogeneous recurrence of order $r$ for the $2L$ streams on the first $N-k+1$ origins. Extend each stream by that recurrence. The fit is exact through time $T=N-k+r$ and $T\ge r(r+3)/2$. This last time can be earlier than $N$.

All extended streams, including their forward shifts, are solutions of the **same** recurrence. This solution space has dimension $r$. Pick a basis $u_1,\ldots,u_r$. The space spanned by these sequences and the pointwise products $u_i u_j$ with $i\le j$ is shift invariant, of dimension at most $r+r(r+1)/2$. Any element vanishing for that many initial positions vanishes forever by Cayley–Hamilton. In particular, this holds for the residuals of (1) and $c_0=b_0$, setting the two unstored top entries permanently to zero. They vanish for $0\le t<T$.

Starting at the actual input, work from low to high positions. The incoming carry and input bits are known. Equation (1) uniquely forces the correct outgoing carry, then the correct output bit. The forced outgoing carry at the last position equals zero in $K$, so as an actual bit it is zero in $\mathbb Z$. This proves the width bound and exact update at every later time, by induction. A bounded integer orbit repeats.

Let $p$ be an eventual period. For each stream the difference between its shift by $p$ and itself solves the recurrence and has a zero tail. Any such solution vanishes from time $r$ onward. To see this, use the first nonzero coefficient of the recurrence polynomial, say at index $a$, to propagate zeros backwards down to index $a\le r$. The statement includes the polynomial $X^r$. Thus the input bits at $k+p,k$ agree. $\square$

**Stable kernels.** Once $N\ge B(k)$ the kernel is unchanged by taking more observations at the same delay. Indeed every relation with last nonzero coefficient at $r\le k$ gives the preceding extension, since $N-k+r\ge B(r)$. The relation therefore holds at all future origins. Higher bit widths make no difference because a nonzero relation already forces the true orbit to stay inside the original width with no top carry. If the kernel is zero it remains zero when rows are added. This covers both ordinary scalar records and the colored records below.

This mechanism uses the binary addition rule. For the matrix of [raw states](Adelic-windows.md) a rational continuation can follow the wrong branch and leave the integers. A power of two gives a rank-one halving stretch of any prescribed length. The binary carries remove that exception.

**Two-step differences.** Let $D$ have entries $d_{i+j+2,u}-d_{i+j,u}$ for $0\le i\le N-k-2$ and $0\le j\le k$. Its columns, together with the first two ordinary columns on the same origins, span the ordinary window of delay $k+2$. Therefore

$$
  N\ge B(k+2),\quad \operatorname{rank}_K D<R
  \quad\Longrightarrow\quad\exists p>0,\quad x_{k+p}=x_k.      \tag{2}
$$

For clarity, the column-span comparison initially gives a cycle at time $k+2$. A dependence polynomial $P$ on the differences gives the ordinary relation $(X^2-1)P$. By kernel stability the latter holds forever. The lowest nonzero index is exactly the one for $P$, at most $k$. Applying the same zero-tail argument therefore gives (2). Every finite difference relation persists. More generally replacing $X^2-1$ by $X^s-1$ costs $s$ extra columns in the cutoff but leaves the entry bound $k$ unchanged for every $s>0$.

The [Lean implementation](../lean/ColoredCarry/CarryWindow.lean) uses `R + 1` for the **number of origins**, so its `R` is $N-k$ in the ordinary test and $N-k-2$ in (2). Its theorems are `rank_defect_returns`, `mod_rank_defect_returns` and `difference_defect_returns`. The stronger [ReturnTime.lean](../lean/ColoredCarry/ReturnTime.lean) gives `kernel_stable`, `difference_kernel_stable`, `rank_defect_cycle` and `difference_defect_cycle` for arbitrary positive lag in the difference case. [Quadratic.lean](../lean/ColoredCarry/Quadratic.lean) supplies the recurrence and simultaneous vanishing argument.

**Integral consequence.** If the orbit never repeats, every nonzero Smith factor of $D$ is one and there are $R$ of them. Otherwise some prime would see a rank defect. Equivalently there exists a single **integer** matrix $P$ with $PD=I_R$. Different primes may require different minors. No individual minor of determinant one is assumed. The same conclusion holds for $A$ at its shorter cutoff. Both conclusions already hold if $x_k$ is outside every cycle.

## 3. The same array at every prime

Put a leg at each vertex of a unit equilateral triangle and write

$$
 W(D)=\sum_{j=0}^{R-1}D_{:j}\otimes e_j\otimes e_j,\qquad
 w=\tfrac32,\quad \mathcal C=w\log_2\sum_\nu 2^{C_\nu/w}.          \tag{3}
$$

Each summand in a model is a restriction by separate linear maps at the three sites of a product of pairwise identity wires. Its $C_\nu$ is the sum of the binary logarithms of the wire dimensions. Allow maps over $\overline{\mathbb Q}$. Charge the sum by $\mathcal C$ as in the [normal form](Tensor-normal-form.md). Give the zero tensor cost zero by convention. Fix any modulus $m_0>1$. Optimize over all such representations of integral tensors $Z\equiv W(D)\pmod{m_0}$ entrywise. This is a restriction on the *output* of the model. Its maps can have denominators. There is no support condition on $Z$.

**Nonrepetition.** The finite statement below only needs $x_k$ to lie
outside every cycle. For $N\ge B(k+2)$ the integer left inverse at the first site takes $W(D)$ exactly to the shared diagonal $\sum_j e_j^{\otimes3}$. Conversely $D$ takes that diagonal to $W(D)$. Thus for the simultaneous comparison of [OpenAI, Theorem 1.3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L207-L250), in bits,

$$
 H(W(D))=P_{v,\lambda}(W(D))=w\log_2 R
$$

at **every** prime and scale in the comparison. There is no adelic loss to exploit by switching primes. At any $p\mid m_0$ applying the same integer left inverse to $Z$ gives the diagonal plus $p$ times an integral tensor. By the [local restriction argument](Recorded-windows.md#2-an-exact-modular-restriction-at-each-depth), letting $\lambda\to\infty$ gives $\mathcal C\ge w\log_2 R$. Taking the $R$ simple summands of (3) attains equality. The modular obstruction also holds for the ordinary record with the cutoff $B(k)$.

**Other cycles.** For an orbit with preperiod $\tau$ and period $h$, there are at most $s=\tau+h$ different columns in $D$. Group equal nonzero columns of multiplicities $t_i$. Each group is one vector and a wire of dimension $t_i$. Concavity gives

$$
 \mathcal C\le w\log_2\sum_i t_i^{2/3}
 \le\log_2 R+\tfrac12\log_2 s .
$$

If the orbit never reaches $1,2$, no $x_{j+2}=x_j$ is possible. Indeed a positive orbit with period dividing two must have one odd step and one even step, giving $1,2$ by the two affine equations. Two even steps decrease the state and two odd steps increase it. Each difference column therefore has a nonzero entry $\pm1$ in its first time origin. Flattening along a delay site gives $R$ independent columns modulo every prime since their supports are disjoint. Every admissible $Z$ has flattening rank at least $R$ in characteristic zero. A summand contributes at most $2^{C_\nu}$ to that rank and $\sum_\nu 2^{C_\nu}\le2^\mathcal C$. This gives the middle row's lower bound.

**Known cycle.** If the first entry into $\{1,2\}$ is at time $\tau$, all difference columns of index $j\ge\tau$ vanish. At most $\tau$ simple summands suffice. This proves the first row and completes the table. For each fixed $m$ the bounds are uniform in the choice of valid bit width and modulus.

**A sharper finite statement.** Write $\tau$ for the first entry time
into $\{1,2\}$, taking $\tau=\infty$ when there is none. Under the
cutoff in (2), for every modulus $m_0>1$,

$$
 \inf\mathcal C=w\log_2\max\{1,\min(R,\tau)\}                \tag{3a}
$$

unless $x_k$ already belongs to a different cycle. If $\tau>k$
and $x_k$ is outside every cycle the earlier left inverse applies.
If $\tau\le k$ the $\tau$ nonzero difference columns are independent
over every field. At time $\tau-1$ a bit of the two-step difference
is $\pm1$ and all later differences vanish. Using just this bit at
origins $0,\ldots,\tau-1$ gives an anti-triangular determinant $\pm1$.
The case $\tau=0$ uses the zero convention.

In particular, a strict cost saving together with $x_k>2$ would certify
a **nontrivial cycle** through that state. Conversely on any such cycle
the equal-column construction eventually gives a strict saving. This
explains why the target for boundedness is a saving at some suitable
width for each fixed start. Asking for a saving at a prescribed delay
fails even on many convergent orbits.

**An elementary check on the exact lower bound.** A wire product with triangle edge dimensions $a,b,c$ can be sliced at its least-dimensional site using at most $\min(ab,bc,ca)\le(abc)^{2/3}$ slices. A slice separates one vector from a two-site tensor. Thus a model gives slice rank at most $2^{\mathcal C/w}$. The following argument covers maps with denominators even when $p$ divides them.

* Work over a number field containing the finitely many coefficients and a local ring at a prime over $p$. At each site collect the subspace spanned by the separate vectors in its slices. Its intersection with the coordinate lattice is saturated, hence a direct summand of that free module over the discrete valuation ring. Choose an integral basis adapted to this summand at each site.
* In those bases the coordinates outside the three slice spaces vanish identically. Reduction preserves these zeros and the dimensions of the primitive summands. Thus the slice rank of the reduction cannot exceed the number of original slices.
* The shared diagonal has slice rank $R$ over every field. If the separate-vector dimensions are $a',b',c'$, contract the first site with a functional annihilating its $a'$ vectors and nonzero on at least $R-a'$ coordinates. Such a functional exists by assigning ones on pivot coordinates in a basis of the annihilator. The resulting diagonal matrix has rank at least $R-a'$ and at most $b'+c'$.

Apply this after the integer restriction to the diagonal. This proof is independent of the tensor preprints. It does not control a small real error.

There is an exact statement over any field. The slice rank of $W(A)$ equals the matrix rank of $A$. A basis of the column space supplies that many first-site slices. Restricting to independent columns and applying a left inverse gives a diagonal of the same size. The [Lean proof](../lean/ColoredCarry/RecordedSlices.lean) gives both inequalities and the direct implication from a small slice decomposition of the two-step tensor to a cycle through $x_k$ (`small_slices_cycle`). The passage between characteristic zero and a residue field for arbitrary algebraic models is a paper argument.

## 4. What arithmetic tensor geometry adds with errors

Use the [two-error transfer](Recorded-windows.md#4-small-real-errors-together-with-divisibility) from the December 11 planar theorem. If the orbit never repeats, the difference tensor comes from a full-rank matrix with entries of absolute value at most one. For integers $b\ge0$, $q\ge1$ allow

$$
 W(D)=Z+G+E,\qquad Z\in2^{-b}\mathbb Z,\qquad G\in2^q\mathbb Z
$$

entrywise. Assume $b+\log_2 R=o(q)$. Then

$$
 \|E\|_F\le\sqrt R/4
 \quad\Longrightarrow\quad
 \mathcal C(Z)\ge(3/2-o(1))\log_2 R.                         \tag{4}
$$

The estimate is for the entire array, including its off-diagonal positions. The absolute error scale depends on $R$, with no exponential factor in the orbit height. This uses a rounded, truncated real inverse on a square minor. The exact integer inverse alone gives no such norm estimate.

**Many time blocks.** Let $u=B(k+2)-k-1$ be the number of origins needed in (2) and $J=\lfloor(N-k-1)/u\rfloor$. Partition the origins into $J$ disjoint consecutive sets of $u$ origins, with possible leftovers. Each set is a valid difference window starting later at the same bit width. For a nonrepeating orbit all $J$ have full rank. Selecting the least squared-error block gives (4) for the larger error allowance $\sqrt{JR}/4$. The input times of two blocks may overlap. Only the tensor row coordinates used in summing squared errors must be disjoint.

This gives a second, genuinely approximate target. For instance, finding models at an unbounded sequence of widths with the stated precision, error and cost at most $1.49\log_2 R$ would rule out nonrepetition. The error must be measured against the same ordered records at all three sites. Small error in an average of transition counts is insufficient.

**Two independent delays.** With sums $j+l$ in place of the copied label $j$, the [exact cost](Sums-of-delays.md) detects recurrences. For $n=2m-1$ columns and two delays ranging from 0 to $m-1$, the [two-error estimate](Approximate-sums.md) tolerates $\|E\|_F\le\sqrt{mn}/8$. The proof weights the columns by their multiplicities and uses real parts of Fourier maps to reach a shared diagonal.

## 5. All three correction colors, over every field

The [Eisenstein theorem in Lean](../lean/ColoredCarry/LatticeWindow.lean) uses the very same [binary adder](../lean/ColoredCarry/BinaryAdder.lean). For $z=u+v\omega$, the four parity classes give corrections $(0,0),(1,0),(0,1),(-1,-1)$. Both signs, in the sense of being negative or nonnegative, persist along every step. Put $x=|u|$, $y=|v|$, $\alpha=x\bmod 2$, $\beta=y\bmod2$,
$h=\alpha\beta$ and $a=\alpha+\beta-h$.

Each magnitude undergoes the addition $\lfloor x/2\rfloor+a x+e_x$ or $\lfloor y/2\rfloor+a y+e_y$, where

$$
 e_x=\begin{cases}\alpha-h&u\ge0,\\ h&u<0,\end{cases}\qquad
 e_y=\begin{cases}\beta-h&v\ge0,\\ h&v<0.\end{cases}
$$

For instance when both are odd the signed correction is $(-1,-1)$. On a negative coordinate this adds one to three times its magnitude before halving. Record the bits and carries of **both** additions in $4L$ streams. The first incoming carry is $e_x$. Thus $h$ itself is linear in the recorded streams, either $e_x$ or $\alpha-e_x$, according to the initial sign. Now $a$ is linear as well. Check $h=\alpha\beta$, both initial carries, and (1) in each coordinate. Every check has degree at most two. The same proof gives the cutoff $B(k)$ for a genuine lattice return over any field, with the lattice point at time $k$ on the cycle. The sign of each coordinate persists, so its magnitude bits determine it along this orbit. The scalar positive axis $v=0$ has precisely the original data with extra zero rows.

* At the manuscript's interior point $5+2\omega$, the record repeats after eight steps. At $N=44$ it has rank eight over **every** field at both eight and nine columns. The [checker](../experiments/check_carry_window.py) certifies a primitive eight-column integer matrix and the ninth column duplicates the first. Thus the exact cost on nine columns is $\tfrac32\log_2(7+2^{2/3})\simeq4.653332$ bits, over the rationals and for every prime modulus.
* On $(x,-1-x)$, $x>0$, the [proved escape](../lean/ColoredCarry/Symbolic.lean) gives an unconditional full-rank family at every prime. The [color-only argument](Expanding-line-rank.md) gives a stronger linear rate over $\mathbb Q$ for a single stream. A cost upper bound that used only the short local rule and applied to this family would fail.

## 6. Reproduction and interpretation

```bash
python3 experiments/carry_window.py 27 --delay 8 --primes 2 3 5 7 11
python3 experiments/carry_window.py 3 --delay 6
python3 experiments/carry_window.py 5 --omega 2 --delay 8
python3 experiments/carry_window.py 1 --omega -2 --delay 8
python3 experiments/check_carry_window.py > /tmp/carry.json
diff -u experiments/carry_window_results.json /tmp/carry.json
```

The scalar examples use $N=B(k+2)$ and the least bit width covering the observed states.
The calculator reports cost bounds for the rational target and each
prime using the [column-direction formula](Recorded-windows.md#column-directions-and-exact-costs-at-finite-width).
With `--lag 3` it uses $N=B(k+3)$ and an odd lag, for which the
alternating tail gives one nonzero direction. `cycle_by` is the
certified upper bound on entry time. A missing certificate is inconclusive.

| Start | $N$ | $R$ | Ordinary rank | Two-step difference rank |
|---:|---:|---:|---:|---:|
| 1 | 20 | 4 | 2 | 0 |
| 3 | 44 | 7 | 6 | 4 |
| 27 | 65 | 9 | 9 | 9 |

For 27 the ordinary matrix has two selected determinants $11,2$, with $11-5\cdot2=1$. For the differences the determinants are $-2,-5$ with $2(-2)-(-5)=1$. Combining the two restricted adjugates with these coefficients produces an integer left inverse in each case. The [checker](../experiments/check_carry_window.py) verifies both products entry by entry. These are finite examples of simultaneous full rank on an orbit that **does later return**.

For a start known to reach the short cycle after $\tau$ steps the exact infinite orders are $\tau+2$ and $\tau$. The two alternating records are linearly independent over every field by their distinct unit bit positions. The last transient cannot be extended back from that cycle, since its input bits disagree with the required state. Hence any annihilator must have a factor $X^\tau$ and the ordinary tail also needs the degree-two factor $X^2-1$. In the difference record the last nonzero time is $\tau-1$ when $\tau>0$. By kernel stability the **finite** ranks at the respective cutoffs are therefore $\min(R,\tau+2)$ and $\min(R,\tau)$ over any field. This explains why one should not expect the test to beat direct iteration on known convergent seeds.

**A conditional range that distinguishes the known cycle.** The [cyclic rank certificate](Cycle-rank-certificate.md) gives rational recurrence order at least $4\,816\,416$ for any positive integer cycle of minimum at least $2^{71}$. A common recurrence on the ordinary record gives one on the state sequence, by linear reconstruction from the bits. Differencing costs at most two orders. Thus under the published verification below $2^{71}$, a **rational** difference rank defect with $k<4\,816\,414$ is equivalent to $x_k\in\{1,2\}$ at the cutoff in (2). For the reverse implication, column $k$ is then zero. The proof over a finite field still certifies entry into a cycle but the rational order floor need not transfer.

The [sums of delays construction](Sums-of-delays.md) uses the same columns on a triangle of observed time sums. Its exact modular cost records the maximal recurrence order across the prime powers. Bounded orbits have bounded cost there, including on other cycles.

The main remaining task is to obtain a cost saving from arithmetic properties of a **fixed positive seed**. A threshold below $\log_2 R$ would force the short cycle directly, but even the elementary flattening bound shows how strong this is. A more limited objective is to break the $\tfrac32\log_2 R$ threshold first and study other cycles separately via [prime-power orders of the cyclic numerator trace](Adelic-cycles.md). The exact gate proof and the tensor comparison have different verification status. Only the indicated finite Lean statements have been kernel checked.
