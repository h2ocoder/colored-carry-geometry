# Canonical zero lifts of unbounded length in the capped binary family

16 December 2026 · [Integer checks](../experiments/drop_switch_lifts.py)
· [Rational completions](Drop-close-completions.md)
· [Previous interval survival](Drop-local-survival.md)

**Result.** Even with $S$ last and only one or two simple children
before the next complex block, there is no absolute bound on runs
of zero lifts for the two exterior congruences. For all sufficiently
large even $D$ there are examples with $\gg\log D$ consecutive
zero lifts ending at depth $D$. The minimum candidate is already
the least representative at the start of the run. This works both
with and without the extra opening and closing of the unread child.

The [completion argument](Drop-close-completions.md) supplies a
single pair of total counts per example, uniqueness, the interval
tests, and a nonintegral rational cycle obeying the two shared-prime
avoidance rules and the exponent cap. Here we prove the arithmetic
part independently. This does **not** bound or construct integer
cycles. A bound specifically for candidates satisfying additional
global tests remains possible.

### Why change the previous construction?

The long run of single children in [the uncapped example](Drop-uncapped-lifts.md)
cannot simply be retained under avoidance at three. In the
[dyadic bands](Drop-overlap-avoidance.md#4-adding-the-condition-at-three)
each single child ends at residue $-1$. In alternating bands at most
one such endpoint is allowed. In the other bands there can be at
most two since two steps multiply by more than two. For $k$ consecutive
singles the endpoints span at most $2+.586(k-1)$ bands, since
$\log_2((3+1/4096)/2)<.586$. Thus
$k\le1.5(2+.586(k-1))+.5$, giving $k\le21$.
Instead we vary many small pairs of layers without changing either
of the two moduli.

## 1. A common modulus and independent switches

Use $O=11,A=110,S=1,H=1000,Z=SH$, $g=\log_2(9/8)$,
$Q_j=\lfloor j/g\rfloor$ and $b_j=Q_j-Q_{j-1}-2$.
A level has left word $OA^p$ and right word $A^{b_j-p}Z$.
Concatenate left words in order, right words in reverse level
order. Append $O$ on the left and prepend $H$ on the right at
the final cut. Let $K$ count left bits and $F$ count right ones,
including these extra pieces. By [the CRT calculation](Drop-spine-crt.md)
the candidate is specified modulo $M=2^K3^F$.

Group levels $(1,2),(3,4),\ldots$ and start each pair with
placements $(1,2)$. Whenever both counts are four, allow a switch
to $(2,1)$. Switches leave the lengths and odd counts on each side
unchanged. There are $\asymp D$ switches, with at most one
nonswitchable pair between neighbors or at either end. Indeed
$5.8<1/g<6$, so four consecutive levels contain at most one
three by differencing the floors.

For a word with action $(bx+c)/a$ use the data $(a,b,c)$.
For one switchable pair the data are

| side | $a$ | $b$ | initial $c$ | change in $c$ |
|---|---:|---:|---:|---:|
| left | 8192 | 59049 | 71225 | 5760 |
| right | 33554432 | 4782969 | 32360285 | $-5598720$ |

For the full left and right words let the data be
$(2^K,B,C)$ and $(U,3^F,V)$. The normalized CRT representative
$r/M$ on $\mathbb R/\mathbb Z$ equals
$$
 \frac{[-C(B3^F)^{-1}]_{2^K}}{2^K}
 +\frac{[V(U2^K)^{-1}]_{3^F}}{3^F} \pmod1.                    \tag{1}
$$
Brackets reduce modulo the subscript. This follows by multiplying
by $M$ and checking both congruences. Each switch adds a fixed
$x_i+y_i$ in (1), independently of every other choice. The two
terms denote changes in the first and second summands respectively.
Indeed the offset of a concatenation is linear in the piece offsets
when all slopes and denominators are fixed.

Number the switches **from the inside out**, starting at 1.
If the part strictly outside switch $i$ has $k_i$ left bits and
$f_i$ right ones, write $B_i$ for three to the number of strictly
inner left ones and $U_i$ for two to the number of strictly inner
right bits. The changes in $C,V$ are
$5760\,2^{k_i}B_i$ and $-5598720\,3^{f_i}U_i$.
In particular the exact order of $x_i$ in the circle is
$$
 2^{K-k_i-7},\qquad 13i-5\le K-k_i-7\le26i-5,                \tag{2}
$$
since each pair has 13 left bits and the extra $O$ has two.

For adjacent switches we have the following **integer relations**
on the circle:
$$
 b x_{i+1}=a x_i,\qquad d y_{i+1}=c y_i .
$$

| separation in pairs | $a$ | $b$ | $c$ | $d$ |
|---|---:|---:|---:|---:|
| 1 | $3^{10}$ | $2^{13}$ | $2^{25}$ | $3^{14}$ |
| 2 | $3^{20}$ | $2^{26}$ | $2^{47}$ | $3^{26}$ |

These follow by substituting the changes above. In the second row
the intervening pair contributes 22 right bits and 12 right ones.
We use no division on the circle. In both rows $a/b>2$ and
$ad-bc\ne0$ by unique factorization.

## 2. Why the two shifts cannot keep cancelling

Write $\|w\|$ for distance to the nearest integer. Let $T$ be the
product of the absolute determinants $|ad-bc|$ in the table.
Fix any integer $1\le h\le D$. Say an index is good if
$\|h(x_i+y_i)\|<\epsilon$, where $\epsilon>0$ is a sufficiently
small **absolute** constant. Two consecutive good indices give
$$
 \|(ad-bc)h x_i\|\le (bd+bc)\epsilon.
$$
Indeed subtract $bc$ times the first sum from $bd$ times the next.
Consequently $\|Th x_i\|<\eta$ with
$\eta=1/(2\max(a+b))$, taking for example
$\epsilon=\eta/(2T\max(bd+bc))$.

In a run of good indices take centered representatives $v_i$ of
$Th x_i$ through the penultimate index. On that shorter run,
$b v_{i+1}=a v_i$ over the **reals**: the difference is an integer
of absolute value below one. Thus the absolute values more than
double at every step unless zero. Starting at
$i\ge i_0=\lceil\log_2(TD)\rceil+2$, (2) rules out zero and gives
$|v_i|\ge2^{-26i}$. Hence $[i,30i]$ cannot consist entirely of
good indices whenever it fits. The disjoint intervals starting at
$i_0,31i_0,31^2i_0,\ldots$ give $\gg\log D$ bad indices,
uniformly in $h$. This argument is why one must keep both multipliers
in the table.

## 3. Small representatives and actual zero digits

Give all switch vectors equal weight. By (1) the absolute $h$-th
Fourier coefficient of the resulting distribution on the circle is
$$
 \prod_i|\cos(\pi h(x_i+y_i))|\le D^{-\kappa}
                 \qquad(1\le h\le D)
$$
for some absolute $\kappa\in(0,1)$ and large $D$, since every bad
factor is at most $\cos(\pi\epsilon)<1$. The constants here are
very weak. No randomness hypothesis on residues is used.

For clarity take $H_*=\lfloor D^{\kappa/2}\rfloor$. The mean of
$H_*^{-1}|\sum_{j=0}^{H_*-1} e^{2\pi i j(w-t)}|^2$ over the
representatives $w=r/M$ differs from one by at most
$2H_*D^{-\kappa}$ for any center $t$, by expansion. Outside
$\|w-t\|<H_*^{-1/2}$ the kernel is at most $1/4$ by the
geometric sum and $|\sin \pi x|\ge2\|x\|$. Thus some representative
lies in that arc. Taking $t=2H_*^{-1/2}$ gives
$$
                H_*^{-1/2}<m/M<3H_*^{-1/2}.                 \tag{3}
$$
Here $m$ is the least positive representative for the selected vector.
In particular $\log m=\Theta(D)$.

Let $M_j$ use only the first $j$ levels without extra pieces, so
$M=12M_D$. Each level multiplies the modulus by at most 209952.
For $L=\lfloor\log H_* /(4\log 209952)\rfloor$,
$m/M_{D-L}<36H_*^{-1/4}<1$ eventually. The final congruences imply
all preceding ones, also if each cut reads through the next $O,H$.
Thus **the least representative is exactly $m$ at every cut from
$D-L$ to $D$**. This proves the asserted unbounded run.

## 4. Finite witness

Run `python3 experiments/drop_switch_lifts.py`. At 16 levels it
compares every switch vector with direct CRT. At 670 levels it
checks the two recurrences and reconstructs a particular vector
from the mask in the script, low bit innermost. Its 11,471-bit
integer is already smaller than one eighth of the plain modulus
at cut 666. Direct CRT with and without $O,H$ gives this same
integer at all five cuts. To check the real side the script sets
$z=a_D c_D y_D/(u_D+3/2)$ in the notation of the completion
note. This rational test point makes $B_D^*=3/2$. It verifies
by integer cross-products that $0<z<1$, every nonempty cut has
actual boundary ratio and proposed slope strictly in $(1,9/8)$,
all scaled offsets are in the relaxed interval, and all five
final spacings exceed three. These strict inequalities persist
on an open interval, hence for infinitely many attainable
$z=2^{-(n-qg)}$ by irrational rotation. The test point itself
need not be attainable. This finite certificate does not check
the asymptotic rational completion for this specific mask.

The mask was found by taking the first 256 normalized shifts,
rounding them and the baseline down in units of $2^{-80}$,
and forming 16 groups of 16 switches. Add the baseline to the
first group. Pair lists four times, keeping sums zero in the next
16 low bits and shifting those bits off. At the last merge also
require the remaining 16 bits zero modulo $2^{16}$. Rounding was
used for discovery only.
