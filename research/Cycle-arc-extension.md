# Four moments for incoming Collatz paths

[Integer checker](../experiments/cycle_arc_extension.py) ·
[Incoming residues](Cycle-minimum-extension.md) ·
[Phase cells](Cycle-phase-refine.md) ·
[Nominal blocks](Cycle-four-band.md)

Use the shortened Collatz map, which halves once at every step.
For a positive integer cycle write $m$ for the minimum, $s$ for
the number of odd states in its least period, and $H_R$ for
the number of those states above $Rm$.

**Computer-assisted theorem.** Suppose $m\ge 2^{71}$ and either
$s\le 2^{16384}$ or $m\le 2^{32781}$. Each row holds independently.

| $R$ | Further hypothesis | Conclusion |
|---:|---:|---|
| 4.42 | $s\ge 2^{110}$ | $H_R>s/100000$ |
| 4.50 | $s\ge 2^{250}$ | $H_R>s/100000$ |
| 4.60 | $s\ge 2^{350}$ | $H_R>s/100000$ |
| 4.70 | $s\ge 2^{600}$ | $H_R>s/100000$ |
| 4.80 | $s\ge 2^{1400}$ | $H_R>s/100000$ |
| 5.00 | $s\ge 2^{3000}$ | $H_R>s/100000$ |
| 5.05 | $s\ge 2^{8192}$ | $H_R>s/100000$ |

The [earlier Fourier argument](Cycle-minimum-extension.md)
counts paths ending in a short interval by summing many frequencies.
Here we split each incoming path into four consecutive pieces and
apply Hölder's inequality. Each fourth power then compares sums of
pairs. This lets us estimate a frequency sum of exponential length
using short tables of pair differences and the Euclidean algorithm.
The calculations allow arbitrary dependence among the choices
on a cycle.

## 1. A phase interval and its allowed words

Assume $H_R\le s/100000$ and $m\le M$. Write $\beta=\log_2(3/2)$,
$P=643173071355$, $Q=2^{40}$ and $T=10^6$. We use
$P/Q<\beta<(P+1)/Q$. At each odd input $x_i$ occurring at time
$t_i$ put
$$
 \log_2(x_i/m)=z_i+\phi_i,\qquad
 z_i\in\mathbb Z,\quad 0\le\phi_i<1,\quad q_i=t_i+z_i.
$$
By [the block construction, §§1–2](Cycle-four-band.md), a block
starts at $q_i-1$ when $q_i-q_{i-1}=2$. It has phase
$\theta=\phi_i/\beta\in[0,1)$, length two or three and one or
two nominal odd visits, respectively. The nominal counts and
rotation of phases hold at arbitrary heights.

Choose the $n<20000$ blocks preceding a reference boundary.
Cut $[0,P)$ at $jQ\bmod P$ for $-n\le j\le0$, trim by $T$
at both ends and allow further trimming at the left. Take
$[l,u)$ in the resulting cell, $w=u-l$, and require the
reference phase in $[l/P,u/P)$. For $-n\le j\le0$ the signed
nominal count to boundary $j$ equals
$S_j=-\lfloor(l-jQ)/P\rfloor$. The phase there differs from
$\theta+S_j-jQ/P$ by less than $T/P$. The checker verifies
$$
 20000\left(\frac{Q}{P(P+1)}+\frac2{2^{71}}\right)+2\cdot10^{-12}<T/P.
$$

Discard any reference for which one of the $n$ blocks or the
following block contains a nominal odd input above $Rm$.
Let $c$ be the maximum number of the points $iQ\bmod P$,
$0\le i\le n$, in a closed circular interval of length
$P\lceil10000w/P\rceil/10000+T$. By
[the population bound, §4](Cycle-phase-refine.md), the number
$Z$ of remaining references satisfies
$$
 Z\ge s\frac{2(50000w-P)-cQ}{100000Q}.                       \tag{1}
$$
Indeed the rotation gives at least $\beta s(w/P-1/50000)$
references before rejection, and each high input rules out at
most $c$ references. The checker only uses positive coefficients.

Take $e$ with $(R/4)^{10000}<(3/2)^e$.
Flag boundary $j$ if $(l-jQ)\bmod P<\lceil eP/10000\rceil+T$.
The ideal phase increases with the reference phase inside a cell.
The extra $T$ absorbs the rotation error. Consequently every possible
$z_i=2$ is flagged. Such a visit must be the
first of a block, since a second has $\phi_i\ge\beta$ and
$R<6$. Require unflagged cuts at $-n$ and zero. At both of
them $t_{i-1}<q_i-1\le t_i$, so the enclosed segment has
exactly the intended odd visits. The reference inputs
$y=2m(3/2)^\theta$ are distinct and have diameter at most
$$
 X=\left\lfloor\frac{812 M (2P+u)w}{2000P^2}\right\rfloor
$$
by [the diameter estimate, §2](Cycle-phase-pair.md).

Process the blocks chronologically. At each flagged boundary merge
the current block with the preceding unit. The checker verifies that
each such block has two nominal odd inputs and follows a single
one-input block or an already merged pair. This allows adjacent
flags, which arise for the larger values of $R$.

| Nominal counts in one unit | Length | Number of choices |
|---|---:|---:|
| 1 | 2 | 2 |
| 2 | 3 | 3 |
| 1, 2 | 5 | 8 |
| 1, 2, 2 | 8 | 30 |

With positions starting at zero, the one-input block has choices
$0,1$. In a two-input block starting at $a$, the first input uses
$a,a+1$ and may also use $a-1$ when flagged. The second uses
$a+1,a+2$. These possibilities follow from $t_i=q_i-z_i$.
Keep all strictly increasing tuples of positions. This gives the
table by enumeration and contains every actual word. Overcounting
is harmless.

## 2. A fourth moment on each of four segments

For a word $v$ write $L_v,O_v$ for its length and odd count
and $C_v$ for its integer numerator, so its action is
$(3^{O_v}x+C_v)/2^{L_v}$. In particular
$$
 C_{uv}=3^{O_v}C_u+2^{L_u}C_v.                                \tag{2}
$$
Split the string of units in four at any three internal unit
boundaries. Let $B=3^o$ for total odd count $o$. For segment
$j$ let $B_j$ be three to the number of odd positions through
its end, and let $A_j$ be the inverse modulo $B_j$ of two to
the number of positions from its beginning to the reference.
Equation (2) gives
$$
 y/B\equiv\sum_{j=1}^4 A_j C_{v_j}/B_j\pmod1.
$$
The checker requires $X<B$. Consequently at least $Z$ different
words land in an arc of length $X/B$, since distinct reference
inputs cannot share that residue.

Choose $H=\lfloor3B/(5X)\rfloor\ge1$. Use the normalized kernel
$$
 K_H(t)=\left|H^{-1}\sum_{k=0}^{H-1}e^{2\pi\mathrm i kt}\right|^2
 =\sum_{|h|<H}\lambda_h e^{2\pi\mathrm i ht},\qquad
 \lambda_h=\frac{1-|h|/H}{H}.
$$
It is nonnegative, $\sum_h\lambda_h=1$, and $K_H(t)\ge289/400$
on $|t|\le X/(2B)$, since $H|t|\le3/10$ and
$\sin x\ge x-x^3/6$ there for $x=\pi H|t|$.
Sum the translated kernel over the entire product of word lists.
Taking absolute values and applying Hölder with weights
$\lambda_h$ proves
$$
 \frac{289}{400}Z\le\prod_{j=1}^4 U_j^{1/4},\qquad
 U_j=\sum_h\lambda_h\left|\sum_{v_j}
 e^{2\pi\mathrm i h A_j C_{v_j}/B_j}\right|^4.                \tag{3}
$$

For one segment drop $j$ and let $N(d)$ count ordered quadruples
with $C_1-C_2-C_3+C_4=d$. Expanding (3) gives
$$
 U=\sum_{|d|\le D}N(d)K_H(Ad/B'),\qquad
 D=2(\max C_v-\min C_v),                                    \tag{4}
$$
where $B'$ denotes its $B_j$. The spread follows exactly from
(2) because the choices form a product.

## 3. Small tables for quadruple counts

For a short subword let $f(r)$ count ordered pairs with numerator
difference $r$, in the integers or modulo a specified modulus.
Then $\sum_r f(r)f(r-d)\le\sum_r f(r)^2$ by Cauchy–Schwarz.
Call this last sum the energy.

Divide a segment into consecutive subwords. For an exact target
$d$, the last subword $v$ must meet a specified difference of
pairs modulo $3^{O_v}$ by (2), since its coefficient is a power
of two. Its modular energy therefore bounds the number of choices.
Fix those choices and divide out $3^{O_v}$, then continue to
the left. The first subword can use its integer energy. For a
target specified only modulo three to the segment's odd count,
the same argument uses modular energy throughout. For $R<5$ the
checker minimizes the product over subdivisions with at most eight odd
positions per subword, or eleven for the refined estimate. Call
the exact-target bound $E$ and the modular-target bound $E_3$.

For segment one, the modulus $B'$ is precisely three to its odd
count. Since $A$ permutes these residues,
$$
 U_1\le E_3\sum_{r=0}^{B'-1}K_H(r/B')
 =E_3\left(1+\frac{b(B'-b)}{H^2}\right),\qquad b=H\bmod B'.
$$
Indeed, in the double sum defining the kernel only pairs
congruent modulo $B'$ survive, and their class sizes differ
by at most one.

### Longer subwords via integer carries

For $R=5$ and $5.05$ we use a selected subdivision with up to
96 odd positions per subword. There is a short recursion for the
energy even when the list of words is too large to enumerate.
For a string of units $v$ let $F_v(r)$ count ordered quadruples
of its words with signed numerator difference $2^{L_v}r$, either
exactly or modulo $3^{O_v}$, according to the desired energy.
If the final unit $b$ has length $l$ and odd count $k$, write
$Q_b(t)$ for its number of signed differences equal to $t$.
Then
$$
 F_{ub}(r)=
 \sum_{t\equiv 2^l r\bmod 3^k} Q_b(t)\,
 F_u\left(\frac{2^l r-t}{3^k}\right).
$$
In fact by (2) the signed difference on $ub$ equals $3^k d_u+
2^{L_u}t$. Subtract the last term and divide by $3^k$.
This leaves the indicated target for $u$, either exactly or
modulo $3^{O_u}$. For the empty string the modular count is
one and the exact count is $\mathbf1_{r=0}$. Thus $F_v(0)$
gives the corresponding energy by reusing the values for equal
prefixes and carries.

For example, take two copies of the sequence of unit odd counts
$(2,5,5)$. One copy has modular energy $398562100$ and the
concatenation has modular energy $130741008065886800$, strictly
less than $398562100^2$. The carry records the constraint between
the copies that is lost on multiplying separate upper bounds.

## 4. A spacing bound for the other segments

Use consecutive continued fraction denominators $q_0,q$ of $A/B'$,
starting with $0,1$. Write $a,b$ for the absolute integer errors
$|q_0 A-p_0 B'|,|q A-p B'|$, beginning with $B',A$. The usual
Euclidean updates preserve the unimodular basis and alternating
signs. For $0<v<q$ and any integer $u$, $|vA-uB'|\ge a$.
Indeed express $(v,u)$ in the basis of the two denominator-numerator
vectors. The first coefficient cannot vanish and the two nonzero
coefficients cannot have the same sign, so their errors add in
absolute value. This also works when $b=0$.

Thus for any run of at most $q$ consecutive $d$ the points
$Ad/B'$ are spaced at least $a/B'$ on the circle. In increasing
order of distance from zero the point numbered $r$ from zero
has distance at least $ra/(2B')$. Using
$$
 K_H(t)\le\min\left(1,\frac1{4H^2\|t\|^2}\right),
$$
where $\|t\|$ is distance to the nearest integer, bounds the sum
in a run by $1+2B'/(Ha)$. Indeed the integral from zero to
infinity of $\min(1,(c/x)^2)$ is $2c$. Consequently
$$
 U\le E\left\lceil\frac{2D+1}{q}\right\rceil
             \left(1+\frac{2B'}{Ha}\right).                  \tag{5}
$$
The checker takes a minimum over selected convergents and the
trivial $(2D+1)E$.

## 5. A refinement for shorter periods

The checker also uses a reduced fraction $p/q$ satisfying
$D|Aq-B'p|\le B'$. It verifies this inequality directly.
For $|d|\le D$ the circle distance between $Ad/B'$ and $pd/q$
is at most $1/q$. For a centered integer representative
$t=pd\bmod q$ with $|t|>W>1$ the kernel is bounded by
$q^2/(4H^2(|t|-1)^2)$. Each class occurs at most
$\lceil(2D+1)/q\rceil$ times, so their total contribution is
at most
$$
 E\left\lceil\frac{2D+1}{q}\right\rceil
             \frac{q^2}{2H^2(W-1)}
$$
by summing both signs and comparing with an integral.

For $-W\le t\le W$ enumerate $0\le d\le D$ with $pd\equiv t\pmod q$,
doubling positive contributions by symmetry. Repeated classes
would only increase the bound. For each $d$ split the segment
into $u,v,w$ with at most seven odd positions at each outside end.
By (2) the prescribed signed difference of four numerators forces
the following corresponding differences on the outside subwords.
$$
 d_u\equiv3^{-O_{vw}}d\pmod{2^{L_u}},\qquad
 d_w\equiv2^{-L_{uv}}d\pmod{3^{O_w}}.
$$
Multiply the exact modular counts at these two residues by the
integer bound for $v$. Indeed fixing the outside choices then
determines the exact middle difference if any. Take the smaller
of this bound and $E$.

For $r=B'\|Ad/B'\|>0$, $x=B'\|Hr/B'\|$, the checker bounds
the kernel by
$$
 \min\left(1,\frac{\min((B')^2,10x^2)}{c(Hr)^2}\right),\qquad
 c=\begin{cases}9&8r\le B',\\4&8r>B'.\end{cases}
$$
This uses $\pi^2<10$, $\sin(\pi t)\ge 2t$ for $0\le t\le1/2$
and $\sin(\pi t)\ge3t$ up to $1/8$ by concavity and
$\sin(\pi/8)>3/8$. For $r=0$ use one.

## 6. From a period cap to a smaller one

Equations (1) and (3) give an upper bound on $s$ by integer
fourth roots and division. The choices of intervals, segment
cuts, subdivision lengths and $W$ only affect the quality of this
bound. The checker rounds all intermediate upper bounds outward.

The [continued fraction bound](Cycle-product-band.md) and
[minimum bound](Cycle-phase-pair.md) give $m\le4115s^2$ for
$s\le2^{16384}$. Thus either initial hypothesis permits
$M=2^{32781}$. The first period estimate is below $2^{16384}$.
Each subsequent period cap gives a fresh bound on $m$ by the
same inequality or the tighter determinant-one interval in
[the phase calculation, §4](Cycle-phase-pair.md). The checker
uses the function `min_bound` from the earlier phase refinement.

Start with $R=5.05$ and descend the rows of the theorem in order
of decreasing $R$. Once $H_R\le s/100000$ forces $s<2^k$,
the same period cap follows under that assumption at any smaller
$R$, since lowering the height threshold can only increase
the count. Each row starts with the previous cap and verifies
strict decreases until the next cutoff.

Run with Python 3.10 or later and assertions enabled.

~~~bash
python3 experiments/cycle_arc_extension.py
~~~
