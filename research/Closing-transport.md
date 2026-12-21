# The cost of dividing a closing carry

21 December 2026 · [Recorded tensors](Recorded-windows.md) · [Cycle test](Adelic-cycles.md) · [Checker](../experiments/check_closing_transport.py) · [Results](../experiments/closing_transport_results.json)

A closing congruence suggests looking for a cheap tensor modulo
$D=2^n-3^s$. For the linear map sending corrections to the $n$
rotated closing carries, such a model exists for **every** binary
itinerary, even one with no scalar closing point. The division that
recovers the actual states restores almost the entire cost.

## 1. The cyclic equation

Fix $a_0,\ldots,a_{n-1}\in\{0,1\}$ with $0<s=\sum a_i<n$ and $D>1$.
All indices are cyclic. Put $A e_i=3^{a_i}e_{i+1}$ and

$$
 B=2I-A,\qquad K=\sum_{j=0}^{n-1}2^{n-1-j}A^j.
$$

Let $b_{i+1}$ be the correction at time $i$, either $a_i$ in the
scalar problem or the two coordinates of the selected color unit
at active steps, zero otherwise. The branch equation $Bx=b$ has
the unique rational solution $x=Kb/D$, since $A^n=3^sI$ and

$$
                        BK=KB=D I.
$$

Thus $Kb$ consists of the rotated numerators. For example its row
zero is the usual sum of $2^{t_j}3^{s-1-j}$ times the colors,
with active positions $t_j$ in increasing order. Integral output
forces the stated branches by reducing the step equations modulo two.

We have $\det B=D$, by the two surviving permutations, and $K$ is its
adjugate. Two minors of size $n-1$ of $B$ are, up to sign, $2^{n-1}$
and a power of three. Take the principal block on $0,\ldots,n-2$,
or rows $1,\ldots,n-1$ and columns $0,\ldots,n-2$. Hence the integer
Smith factors are

$$
             B:\ (1^{n-1},D),\qquad K:\ (1,D^{n-1}).        \tag{1}
$$

The second formula follows by inverting the first over $\mathbb Q$
and multiplying by $D$. Every entry of $K$ is a product of powers
of two and three, thus a unit modulo $D$.

## 2. A one-dimensional residue and its quotient

Take an index $j$ with $b_j=0$. Choose an integer row $v^{\mathsf T}$
with $v_j=1$ and
$v^{\mathsf T}\equiv K_{j,:}/K_{jj}\pmod D$. All two-rowed minors of
$K$ vanish modulo $D$ by (1). Therefore

$$
 Z=K_{:j}v^{\mathsf T}\equiv K\pmod D,\qquad
 L=(K-Z)/D,\quad BL=I-e_jv^{\mathsf T}.                      \tag{2}
$$

In particular $L_{:j}=0$. Deleting row $j$ after multiplying by $B$
gives the identity on all the other columns. This is an integral left
inverse there, valid at every prime.

Closure is equivalent to $D\mid v^{\mathsf T}b$ coordinatewise.
If it holds we can change $v$ by multiples of $D$ off the pivot
so that $v^{\mathsf T}b=0$ **exactly**. Indeed the nonzero corrections
generate a saturated subgroup of their integer coordinate space.
One unit is primitive, and any two different color units form an
integer basis. Thus $-v^{\mathsf T}b/D$ is an integer combination of
the nonzero corrections. Use those coefficients in the change.
Conversely such a lift proves closure. For this lift, $Lb=x$.
The argument applies to one coloring at a time. Joint saturation
for several colorings requires care, as in [the E6 test](E8-carries.md).

## 3. Exact trade-off before contraction

Use the unit triangle, $w=3/2$, binary logarithms, and the aggregate
cost of [the recorded tensor](Recorded-windows.md#1-cost-and-hypotheses)
$W(K)=\sum_i K_{:i}\otimes e_i\otimes e_i$. In a modular comparison
the output is any integral tensor in the given residue class, without
a diagonal-support condition. Then for every modulus $m>1$,

$$
 \min_{Y\equiv W(K)\bmod m}\mathcal C(Y)=
  \begin{cases}
   \log n & m\mid D,\\
   w\log n & m\nmid D.
  \end{cases}                                              \tag{3}
$$

If $m\mid D$, use $W(Z)$ in (2). It has one direction and a wire
on $n$ labels. A flattening at a label site already has rank $n$
modulo any prime of $m$. If $m\nmid D$, some $p^h\mid m$ has
$h>v_p(D)$. Apply the [prime-power bound](Recorded-windows.md#2-an-exact-modular-restriction-at-each-depth)
to the Smith factors (1). The $n$ individual summands always attain
the upper bound in the second case.

More generally let $Z$ range over all **integer matrices** congruent
to $K$ modulo $D$ of rational rank $r$, $1\le r\le n$, and put
$L=(K-Z)/D$. We have the sharp simultaneous bounds

$$
 \begin{aligned}
    \mathcal C(W(Z))&\ge w\log\big(r-1+(n-r+1)^{2/3}\big),\\
    \min_{Y\equiv W(L)\bmod m}\mathcal C(Y)&\ge w\log(n-r)
                    \qquad(r<n,\ m>1).                     \tag{4}
 \end{aligned}
$$

The first charge concerns the exact matrix lift. All $n$ columns
are nonzero, so the [flag bound](Recorded-windows.md#a-stronger-lower-bound-from-nested-spans)
applies. For the second, $BZ/D=I-BL$ is integral of rational rank $r$,
thus has rank at most $r$ over every residue field. Hence $BL$ and
therefore $L$ have rank at least $n-r$ in each such field. Use the
prime restriction on $W(L)$.

To attain both, keep $r$ original columns of $K$ including $j$, and
use $K_{:j}v_i$ in the remaining positions. The kept columns are
independent and the group sizes are $n-r+1,1,\ldots,1$. The quotient
has zero columns on the kept indices. Multiplying by $B$ and retaining
only the other rows gives an identity on its other $n-r$ columns.
These give the matching upper bounds by grouping the first tensor
and listing the second. For $r=n$ the quotient can be zero.
The extra constraint $Zb=0$ for a given closing color was proved
for $r=1$ in Section 2.

## 4. What if the first model uses arbitrary entries?

Let integral tensors satisfy $W(K)=Z+D E$, with no restrictions on
their supports. Write $B_1$ for application of $B$ at the first site.
Then

$$
       \mathrm{Diag}_n=(B_1 Z)/D+B_1 E
$$

where both summands are integral. If $Y\equiv E\bmod m$ is any
integral output then $(B_1Z)/D+B_1Y$ is a modular model of the shared
diagonal. The first-site maps cost nothing geometrically. The
diagonal lower bound and the rule for adding two models give

$$
                 2^{\mathcal C(Z)/w}+2^{\mathcal C(Y)/w}\ge n.       \tag{5}
$$

In particular if $\mathcal C(Z)\le\log n+O(1)$ then the second
model costs at least $w\log n-o(1)$.

There is also a simultaneous two-error form. Write
$E=Y+G+F$ with $Y$ dyadic of denominator $2^b$, $G$ integral
divisible by $2^q$, and $\|F\|_F=o(\sqrt n)$. Suppose
$b+\log n=o(q)$ along the family. The weighted shift has operator
norm at most three, hence $\|B_1F\|_F\le5\|F\|_F$. The diagonal now
has a model $(B_1Z)/D+B_1Y$ with the same bit counts and small
relative error. The [planar theorem, as used here](Recorded-windows.md#4-small-real-errors-together-with-divisibility)
gives a lower bound $(w-o(1))\log n$ on its aggregate cost. The same
bound follows for $\mathcal C(Y)$ if $\mathcal C(Z)\le\log n+O(1)$,
since $2^{\mathcal C(Z)/w}=O(n^{2/3})$.

## 5. The eight-step example and the limit of the test

At `11101010`, $n=8$, $D=13$. Equation (3) gives 3 bits modulo
13 and 4.5 bits modulo 169. The quotient in (2) costs
$\tfrac32\log_2 7$ bits at **every** modulus. The checker takes
$j=4$ and $v=(9,6,4,7,1,5,10,11)$. For colors `01102` this row
already kills $b$, the carry begins at $(65,26)$ and the state
at $(5,2)$. The scalar correction has carry 283 and fails closure.
It has exactly the same transport $K$.

The [checks](../experiments/check_closing_transport.py) cover all
1,623 admissible binary words of lengths 2 through 10 with $D>1$,
14,749 rank choices, and 5,133 marked colorings up to length seven.
Reproduce with `python3 experiments/check_closing_transport.py`.
The lower bounds use the external tensor comparison results specified
in the recorded-window note. They apply **before** contracting by $b$.
A possible remaining source of a saving is the arithmetic of the
specific input and its rotations. A small residue model for $K$ alone
cannot distinguish a closing from a nonclosing word.
