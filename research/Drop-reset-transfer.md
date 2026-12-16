# Exact arithmetic across phase resets

16 December 2026 · [Checker](../experiments/drop_reset_transfer.py)
· [Phase prediction](Drop-phase-lock.md) · [Fixed-count root theorem](Drop-reset-root.md)

There is a single integer whose orders at two and three decide the
two placement tests. Over a complete reset the surviving fraction
of open inputs is, up to a small explicit rounding error,

| Pairs to the next low phase | Bits consumed | Allowed schedules | Fraction |
|---|---:|---:|---:|
| 4 | 149 | 16 | $2^{-145}$ |
| 5 | 187 | 32 | $2^{-182}$ |

These are counts, with no independence assumption. At the root
the same fractions hold **asymptotically** even for a growing
number of resets after real/CRT uniqueness, by a separate
[arithmetic argument](Drop-reset-root.md). There remain many
integers in that range, each on a different exterior.

## 1. One integer instead of two endpoints

Use the standard $S$-last order of [the phase theorem](Drop-phase-lock.md).
At a cut let $K,s$ be the bits and ones still unread,
$\lambda=3^s/2^K$, with $s$ even. The input and output of the
unread block are $u,y$. Define
$$
 C=2^K y-3^s u,\qquad Z_*=C+5(2^K-3^s),\qquad
 H_*=5(3\cdot2^{K-2}-4\cdot3^{s-2}),\qquad W=Z_*-H_* .
$$
For an actual word, $C$ is just its affine offset numerator.
When testing an integer these are required values. In particular
one can start at $C=(2^N-3^{2q})m$ without building the orbit.

Write $p$ for the number of simple children before the complex
child, $r=b-p$ after it, and use primes for the child. The
flanks are $OA^p$ and $A^r Z$ in the previous notation. The key
identities are
$$
 \begin{aligned}
 W&=2^{K-2}(4y+5)-3^{s-2}(9u+25),\\
 W&=2^{3p+2}3^{2r+2}Z_*'.
 \end{aligned}                                                    \tag{1}
$$
The first follows by expanding, the second by substituting
$u'+5=9^p(9u+25)/2^{3p+2}$ and
$y'+5=8^{r+1}(4y+5)/9^{r+1}$, with
$K'=K-3(b+2)-1,\ s'=s-2(b+2)$. At the terminal $OA^4Z$,
$W=0$ by direct composition.

At a child the boundary conditions $u'\equiv7\bmod8$ and
$y'\equiv1\bmod9$ imply $Z_*'\equiv4\bmod8$ and
$Z_*'\equiv6\cdot2^{K'}\bmod9$. Consequently
$$
  a=v_2(W)=3p+4,\qquad c=v_3(W)=2r+3,\qquad
  2a+3c=6b+17.                                                   \tag{2}
$$
These are exactly the two exterior valuations when they take
these values, by the first identity in (1) since $a<K-2,c<s-2$
at a nonterminal standard node. No wrap or approximate real
logarithm is needed. Extract $p=(a-4)/3,\ r=(c-3)/2$, require
allowed integral placements, divide by $2^{a-2}3^{c-1}$ and
subtract $5(2^{K'}-3^{s'})$ to get $C'$. Keep the next boundary
and interval checks. A sum of valuations alone does not imply
those checks.

For a whole proposed standard line, successful extraction down
to the terminal **with terminal equality** is an exact closure
criterion. Composing (1) back gives exactly the offset of the
specified word. The root equation then implies all bits by
successive parity lifting, since the starting value is integral
and every prefix numerator multiplier is odd. This tests closure,
not least period or the first-drop tree of an arbitrary word.

## 2. The finite state at a nonterminal cut

Use the following set of integers with no assumption of closure:
$$
 \mathcal C_K=\{C:\ 2\cdot2^K<C<3\cdot2^K,\quad
             C\equiv1\pmod8,\quad C\equiv2^K\pmod9\}.
$$
It has $B_K=2^K/72+O(1)$ members, error at most one.
These are precisely the eligible open inputs modulo $2^K$.
Indeed
$$
 u\equiv-C(3^s)^{-1}\pmod{2^K},\qquad
 y=(3^s u+C)/2^K=\lfloor\lambda u\rfloor+3 .
$$
One obtains $u\equiv7\bmod8,\ y\equiv1\bmod9$. Conversely
these input and floor tests give exactly this class, with no tie
because $u$ is odd. Positive representatives can always be taken.
The only data needed at the cut are $C,K,s$.

For a specified series of flanks write their combined maps
$L(x)=(3^{s_L}x+c_L)/2^{k_L}$ and
$R(x)=(3^{s_R}x+c_R)/2^{k_R}$. Direct composition gives
$$
 C=3^{s_R+s'}c_L+2^{k_L}3^{s_R}C'+2^{k_L+K'}c_R .             \tag{3}
$$
This is valid for every formal integer $C'$. It really lifts
open input paths. The parent equation implies
$3^{s_L}u+c_L\equiv0\bmod 2^{k_L}$ and
$2^{k_R}y-c_R\equiv0\bmod 3^{s_R}$ by reduction and cancellation
of units. Thus the child endpoints are integers with the required
numerator $C'$. Every left piece has its declared bits by the
same parity argument. The right pieces are read forward from their
integer inverse endpoints.

Equivalently one may use just the forward orbit, (2) evaluated via
$9u+25$ and $4\lfloor\lambda u\rfloor+17$, and the terminal cut
conditions above. For clarity, if $F=\lfloor\lambda u\rfloor+3$,
then the inverse of $F$ on a tested layer is an integer $w$ with
$w\equiv1$ or $7\bmod9$. The next $F'$ is $1\bmod9$ by its
ternary valuation or the final cut condition. The bound in
[§4 of the phase proof](Drop-phase-lock.md#4-an-exact-forward-test-for-integer-closure)
gives $-3<w-F'<5$. The two possible residues of the difference,
$0$ and $-3$ modulo 9, force $w=F'$. This argument also works
for an open test stopped at a nonterminal cut.

## 3. Why an entire reset can be counted exactly

Use paired placements $(1,2)$ or $(2,1)$ and the count rotation
with $v=9/8,\ g=\log_2 v,\ \eta=6-1/g,\ \rho=2\eta$.
At a proper pair start let $\phi=\log_v\lambda\in(0,1)$.
Call $0<\phi<\rho$ low. Count a reset interval from a low start
up to, but excluding, the next low start. Both cuts are required
to be nonterminal with the stated slope bounds. By the rotation
$\phi\mapsto\{\phi-\rho\}$ it takes $\ell=4$ or 5 pairs,
and the phase wraps exactly once. One of the $2\ell$ simple
counts is three, the others four. Thus
$$
       \Delta q=12\ell-1,\qquad \Delta K=38\ell-3 .
$$
No consecutive counts are three. The layer immediately before
a low cut has count four since the previous phase is $\phi+\eta<1$.

**The floor band propagates through all these layers.** Put
$d=C/2^K$. In the notation of the phase proof,
$$
 d=D+t_r d',\quad
 D=15/4-(20/9)\lambda+5(\lambda-1)-5t_r(\lambda/G_b-1),
 \quad t_r=(9/32)v^r,\quad G_b=v^{b+2}/2 .
$$
For each $p=1,2$, checking the endpoints of
$[.99,v]\cap G_b[1,v]$ proves the following by linearity.

| $b$ | Allowed child $d'$ | Resulting $d$ |
|---|---|---|
| 4 | $[2,3]$ | $(2.27,2.86)$ |
| 3 | $[2.27,2.86]$ | $(2,3)$ |

Start at the inner low cut and apply this table outwards.
It also works through earlier paired layers all the way to a
root with $z>.99$ under the usual count law. At each layer
the congruences in §2 propagate by (3), or just by the initial
111 and final $Z$. In particular this is a test of the actual
floor, including the possible one-pair timing ambiguity.

For each of the $2^\ell$ schedules, **every** member of
$\mathcal C_{K-\Delta K}$ gives a member of $\mathcal C_K$ by
(3). The map is injective for a fixed schedule. Different schedules
give disjoint images because (2) reads off the schedule one
layer at a time. Conversely every survivor has one of these
child numerators. The exact fraction is therefore
$$
       \frac{2^\ell B_{K-\Delta K}}{B_K}
       =2^{3-37\ell}\big(1+O(2^{-(K-\Delta K)})\big).           \tag{4}
$$
The same bijection composes for any finite succession of resets.
It gives the joint count directly, without modeling the tests
as independent random events.

## 4. What the root changes

Let $\mathcal D=2^N-3^{2q}>0$. At the root one must also have
$\mathcal D\mid C$. In (3) the coefficient of the remaining
$C'$ is a unit modulo $\mathcal D$. Thus for each fixed mask
and any interval $I\subset(2,3)$ for $d'$ one gets **exactly
one residue class** for $C'$ modulo $72\mathcal D$ after the
two child conditions. The number of positive integer candidates is
$$
              \frac{|I|2^{K'}}{72\mathcal D}+O(1),             \tag{5}
$$
with rounding error at most one. In particular every mask passes
if the main term exceeds one. When it is below one, discarding the
rounding error would lose precisely the possible exceptional point.
The [fixed-count root theorem](Drop-reset-root.md) addresses this
regime by counting the different masks together.

More generally any specified root numerator residue modulo an
integer $G$ coprime to six can replace the divisibility condition
in this count, with $G$ in place of $\mathcal D$. To ask merely for
$u\equiv y\bmod M$ at the root, the precise necessary and sufficient
condition on $C$ is $\gcd(M,\mathcal D)\mid C$. Changing the input
by $2^N$ changes the return difference by $-\mathcal D$, and a solution can be
made positive by adding multiples of $M2^N$ to the input. A
power-of-two or power-of-three test of the root difference without
a height constraint cannot resolve closure.

Run `python3 experiments/drop_reset_transfer.py`. It verifies the band
bounds, the terminal identity, both reset lengths on actual proper
slopes, all 48 schedules and three inner numerators per schedule.
The remaining bit counts are 504 and 653. The examples are open paths. The general
counts come from the bijection, not enumeration of enormous sets.
