# Both stride primes at the least positive CRT representative

16 December 2026 · [Canonical construction](Drop-reset-canonical.md)
· [Prime selection](Drop-prime-boxes.md) · [Local controls](Drop-prime-returns.md)

The $23,83$ phase predictions can be imposed on **the same integer
at every exposed cut**, even after it becomes the least positive CRT
representative. This gives an obstruction to using these local
predictions to force an early incompatibility.

## 1. Statement and limits

There is a constant $\tau>0$ and an unbounded sequence of positive
integers $m$ with paired exteriors from the root through a low cut
at even depth $D$. Write $i=n-D$ for the number of nodes left there.
Use the [canonical tests](Drop-reset-canonical.md), with total
counts $n,q$, drift $\delta=n-qg>0$, and required numerator
$C=2^K y-3^s u$ at a cut with $K$ bits and $s$ ones remaining.
The following hold together.

* Throughout the last $h\asymp(\log m)^\tau$ pairs, $m$ is
  the least positive representative even for the plain exterior
  class. This interval contains $\gg h$ complete resets.
  All $D$ exposed layers pass both valuation tests. The real
  floor holds also at cut $D$.
* At $D$ both 23 and 83 divide $2^K-3^s$. At **every** low
  cut of these last $h$ pairs, including $D$, one may prescribe
  $y-u\bmod p$ for each $p\in\{23,83\}$ dividing the local
  $2^K-3^s$. In particular all these differences can vanish at
  their respective primes. One can also specify $m\bmod1909$.
  The hit locations are known before the prescriptions are made.
* At $D$ itself the next binary placement and paired real forecast
  agree, but the next inverse placement differs. The valuation
  sum misses by six. The binary and real predictions can be made
  to agree on any prescribed next $h$ pairs.

The counts can be selected in three ways.

1. One can keep $m<q<m^{13/12}$.
2. On a second sequence one can require **$i$ prime** with
   $m<q<m^{65/12}$.
3. For each such exterior there are also infinitely many linked
   choices $i=j$ and $i=P(j)$, both working with the *same* $m$
   and exterior, using different totals. This last assertion has
   no polynomial bound on $q$.

These are necessary tests up to the indicated cut. A prescribed
difference of zero modulo a prime means divisibility, with no
equality of endpoints required. The counts are chosen **after**
the integer and exterior, and the constructed integer fails on
the next layer. This leaves the problem for prescribed convergents
and integer cycles open.

## 2. Set the hit pattern before choosing the integer

Use $L=1909$, $b=902$, $g=\log_2(9/8)$.
Take large even depths $D$ with $\{D/g\}$ in a fixed closed
subinterval of $(0,\rho)$ of positive length, $\rho=2(6-1/g)$.
These depths have bounded gaps by irrational rotation. Initially
use $Q_d=\lfloor d/g\rfloor$ for $0\le d\le D+2h+10$.
Prescribe
$$
        i\equiv1,\qquad q_i=\lceil i/g\rceil\equiv303\pmod b .
$$
The [slope test](Drop-prime-boxes.md) gives a joint hit at $D$.
For a finite check of these two classes alone, $i=P(1078685)=16790731$
satisfies both and is low. The [checker](../experiments/drop_prime_phase.py)
verifies the classes. This example has no prescribed exterior.
The powers of 2 and 3 are fixed modulo $L$ by their exponents
modulo $b$, by the orders of 2 and $3^7=2^{12}\bmod L$.
At each earlier depth $d$ the unread node and token counts are
$i+D-d$ and $q_i+Q_D-Q_d$. Thus all modular slopes, transfer
coefficients and hit tests are fixed, including those at the
root. The low phases through this finite prefix are taken at
zero drift, using $\{d/g\}$ at proper even depths. The eventual
exponentially small drift leaves these choices unchanged. Indeed
each threshold comparison through $D+2h+10$ reduces to an
irrational rotation at a positive index $O(D)$, with separation
$\gg D^{-11}$ by [the logarithmic bound](Drop-reset-height.md).
The root itself uses its actual slope below one.

Use the scales from [the canonical proof, §1](Drop-reset-canonical.md):
$s_0=\lfloor D^\tau\rfloor$, $H=2^{s_0}$,
$h=\lfloor s_0/200\rfloor$ with $\tau$ sufficiently small.
At $D$ set $C_D\bmod L$ by the two prescriptions, since
$C_D\equiv 2^K(y-u)\bmod L$. Propagate outward by the affine
[offset identity (3)](Drop-reset-transfer.md). The previous
low hits of either prime are at least 47 pairs before $D$.
The [14-pair theorem](Drop-prime-returns.md) thus gives placements
on the last $h$ pairs meeting **all** the earlier prescriptions
with this fixed $C_D$. The proof there works for any formal tail
residue, since varying the tail just translates the outputs.

## 3. Make the root agree while keeping the representative small

Fix $m\equiv m_0\bmod L$. At $D$ prescribe the future binary
bits and the opposite first inverse placement by the terminal
classes of [the canonical proof](Drop-reset-canonical.md).
Use its notation
$$
 M_D=2^{13D/2}3^{2Q_D-5D},\quad J=2^A3^B,
 \quad A=13h+3,\quad B=2(b_{D+1}-p_*)+4,
$$
where $b_{D+1}$ is the next simple count and $p_*$ the opposite
placement. Each schedule gives a class modulo $JM_D$, now
refined to one modulo $LJM_D$.

Keep the canonical free switches of counts $44$ at distances
$D^{1/3}$ through $D^{2/3}$ pairs from the end. Reserve also
17 successive proper pairs just after the first root pair,
disjoint from that band and the last $h$ pairs. Freeze the rest.
With $C_D$ fixed, the propagated $C_0\bmod L$ is a constant plus
a sum of independent switch contributions. Indeed each pair
keeps both flank slopes, lengths and odd counts, and the deeper
offset coefficient is a unit. Select a largest class of free
masks by their contribution modulo $L$, of relative size at
least $1/L$. The [17-pair result](Drop-prime-returns.md) lets
us fix the reserve to give
$$
                  C_0\equiv(2^{3q+n}-3^{2q})m_0\pmod L
$$
for this entire class. This is now an ordinary condition on the
sum of free switch contributions modulo $L$.

Here is the detail ensuring the small representative still exists
inside that class. Let $\theta_a$ be the uncorrected CRT increments
$x_a+y_a$ of the canonical proof on the circle, and $\theta'_a$
the increments upon refining the class by $m_0\bmod L$. The latter
are additive by CRT since $L$ is coprime to $JM_D$. They satisfy
$L\theta'_a=\theta_a\bmod1$. Write $\psi_a$ for the contribution
of switch $a$ to $C_0\bmod L$. Expand the selected-class indicator
in its $L$ finite Fourier characters. For a character $t$ and
integer frequencies $0\le f\le H$ the phases in each switch
product are
$$
            f\theta'_a+t\psi_a/L .
$$
After multiplication by $L$ these equal $f\theta_a\bmod1$.
Consequently every common detecting window of the canonical proof
still separates the codes for any two frequencies at threshold
$\epsilon/L$. To bound nonzero frequencies against the **zero
code**, use the zero vector as reference, since $f\theta_a$ itself
is detected for every $1\le f\le H$. In detail, bin with a
central interval of radius $\epsilon/(4L)$ and all other bins
of diameter less than $\epsilon/L$. Each nonzero frequency has
at least one noncentral letter per window. Different frequencies
have different codes in each window by subtraction at fixed $t$.
Each noncentral letter costs a factor at most
$\cos(\pi\epsilon/(4L))<1$ in the absolute Fourier product.
Thus the [window and Hölder argument](Drop-reset-root.md)
still gives a sum $o(1)$ over $1\le f\le H$ for each character,
after decreasing the fixed $\tau$ if needed. Averaging over $t$
and conditioning costs at most the fixed factor $L$.

The same Fejér argument on the refined circle therefore gives
$$
         H^{-1/2}<m/(LJM_D)<3H^{-1/2}.
$$
The fixed extra factor $L$ does not change $m<M_{D-2h}$ or any
of the exponential estimates in the canonical proof. This
integer follows the prescribed flanks and boundary classes. Once
the counts are chosen, its actual required $C_0$ has the selected
residue. Inverting the offset identity modulo $L$ forces every
selected $C_d$ through $D$ to be the corresponding actual required
residue. This uses the same integer throughout.

## 4. Select counts, including a polynomial prime option

By [the canonical drift construction, §2](Drop-reset-canonical.md)
there is an open target interval for $\delta=n-qg$ of width $w$
with $\delta\asymp1/m$. The bounded extra factor in §3 gives
$$
 \log_2 m=c_M D-\Theta(s_0),\qquad
 \log_2(1/w)=aD-\Theta(s_0),
 \quad c_M=13/2+(2/g-5)\log_2 3,\quad
 a=c_M+(10\log_2 3-13)/2 .
$$
In particular $1<a/c_M<13/12$ (equivalently use $a=2\log_2(3)/g$).
With $n=i+D$ and $q=q_i+Q_D$ we have exactly
$$
               \delta/g=\{D/g\}-(q_i-i/g).
$$
Thus on $i\equiv1\bmod b$ the remaining conditions amount to
one open arc of length $w/(bg)$ for $\{i/(bg)\}$, near
$(303-\{D/g\})/b$. It imposes $q_i\equiv303\bmod b$ as well.
For any hit of this arc with $i$ sufficiently large, the real
forecast holds and the floor band propagates to the root as
in [the transfer proof](Drop-reset-transfer.md). This realizes
the tests and the prescribed next failure.

**Ordinary size bound.** Take a large convergent denominator $R$
of $1/g$ and the largest eligible $D$ with $2^{aD}<R$. Then
$\log_2 R=aD+O(1)$ and $Rw\to\infty$. Among $i=1+bt$ with
$R\le t<2R$ the arc is hit, since a block of $R$ rotations
by $1/g$ is within $1/R$ of a translated permuted $R$-grid
by convergent approximation. Hence $q\asymp R$ and
$\log q/\log m\to a/c_M$.

**Prime size bound.** Instead take the largest eligible $D$ with
$2^{3aD}<R$ for the same kind of convergent denominator, and
put $X=R^{5/3}$. We show a prime $i\in[X,2X]$ in the desired
progression hits the arc. Here $wX^{1/5}$ grows faster than any
power of $\log X$. For $1\le l\le X^{1/5}$ and $0\le v<b$ use
$$
                      \xi=l/(bg)+v/b .
$$
By Dirichlet take a reduced $u/d$ with
$d\le4bR$, $|d\xi-u|\le1/(4bR)$. Then $ld>R/2$. Otherwise
$0<ld<R$ and the convergent numerator $a_R$ would give
$$
 1/R\le\|ld\,a_R/R\|
 \le\|ld/g\|+ld/R^2\le 1/(4R)+1/(2R),
$$
a contradiction. Hence $d\gg X^{2/5}$ and $d\ll X^{3/5}$.
Since $|\xi-u/d|\le d^{-2}$, the
[Vinogradov–Vaughan bound](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.12520)
(Lemma 3.13) and partial summation give
$O(X^{4/5}\log^4 X)$ for the unweighted prime exponential sum.
Average the $b$ additive characters to impose the progression.
[Erdős–Turán and the prime number theorem in progressions](Drop-prime-boxes.md)
give the desired count as
$$
       \frac{w}{bg}\,\#\{X\le p\le2X:p\text{ prime},\ p\equiv1\bmod b\}
                +O(X^{4/5}\log^5 X).
$$
The main term dominates. Thus $q\asymp X$ and
$\log q/\log m\to5a/c_M<65/12$.

**Linked choices.** After fixing the exterior and $m$, use the
[joint occurrence theorem](Drop-prime-boxes.md) with both positions
$1\bmod b$, both frequencies $1/(bg)$ and the same target arc
twice. The interval is fixed before taking $j$ large. No estimate
uniform in shrinking arcs is needed or inferred. The totals for
$j$ and $P(j)$ share all exposed counts and modular data. These
are separate candidate returns. For two cuts on one open word
see [the phase example](Drop-prime-phase.md).
