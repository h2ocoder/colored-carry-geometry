# Canonical zero lifts with all five prime tests

16 December 2026 · [Exact witness](../experiments/drop_prime_switches.py)
· [Completion and spacing proof](Drop-prime-completions.md)
· [Checkpoint certificate](Drop-spine-primes.md)
· [Earlier power bound](Drop-power-lifts.md)

The binary placements in the earlier switch construction necessarily
create shared factors of five. Allowing all standard placements
removes that obstruction. We can keep the integer candidate in the
same residue classes as a full rational cycle at all five primes,
including all the exposed binary and ternary digits.

## Theorem

Use $O=11$, $A=110$, $S=1$, $H=1000$, $Z=SH$. All nonterminal
levels have the form $OA^p I A^{b-p}Z$ with $0\le p\le b$.
There is a constant $\sigma>0$ and an unbounded sequence of depths
$D$ with the following properties.

* A positive integer $m\equiv1\bmod385$ is the least simultaneous
  representative at each of the last $\gg D^\sigma$ consecutive
  exterior cuts through $D$, both with and without reading the extra
  $O,H$ of the next block. The relaxed real interval is satisfied
  through $D$, with uniqueness throughout this run.
* For one pair of counts $s=2q$, $N=3q+n$ per example, exponentially
  many distinct positive rational cycles of least odd period $s$
  have this exterior. With $M$ the final modulus including $O,H$,
  each minimum $m'$ satisfies
  $$
    m'\equiv m\pmod{385M},\qquad
    0<|m'-m|<2^{-\lfloor m^{1/41}\rfloor}.
  $$
  The denominator is prime to $2,3,5,7,11$. There is no shared
  first-drop landing receiving two distances divisible by the same
  one of those five primes. All odd-to-odd exponents are at most four.
* Simultaneously, for every distinct pair of shortened states,
  $$
    |x-y|\ge c\,m'\,2^{v_2(x-y)}3^{v_3(x-y)}
  $$
  with an absolute $c>0$. The common reduced denominator has
  $N-O(\sqrt{N\log N})$ binary digits.

The proof starts here and finishes in the [companion note](Drop-prime-completions.md).
Counts are selected after the exterior. The exponent is very small.
This is a limitation on necessary tests. It gives no example of
integer closure, no conclusion about all primes, and no fractional
saving in the exponent of $M$.

## 1. Reusable choices preserving the prime constraints

Put $g=\log_2(9/8)$. We will take $n\equiv1$, $q\equiv3\bmod60$
and $0<\delta=n-qg\ll1/m$. Number the levels from the inside in
this section. Use $q_i=\lceil i/g\rceil$ for $0\le i<n$,
$q_n=q$, and $b_i=q_i-q_{i-1}-2$. Then
$q_{n-j}=q-\lfloor(j-\delta)/g\rfloor$ for $1\le j<n$.
Consequently the count string read **from outside** agrees with
the increments of $\lfloor j/g\rfloor$ minus two through any range
where $\delta<j-g\lfloor j/g\rfloor$. This includes the first
nine levels for small $\delta$. In particular the final transition
in inside-out order ends with a three preceded by seven fours
after the previous three. Earlier gaps between threes are eight
or nine as in the [finite automaton](Drop-spine-primes.md#3-simultaneously-testing-seven-and-eleven).

Use that note's triples of input and output modulo 77 and scaled
offset $w=V_i(0)/5\bmod5$, at the prescribed phase
$q_i+i\bmod4$. Fix the terminal triple $(1,1,1)$ at phase zero.
It is reachable from checkpoint B followed by the final three.
For any such path the fixed point is $1\bmod385$. Indeed
$\mathcal D=2^N-9^q$ is congruent to 295 modulo 25, 7 and 11.
Thus it is invertible modulo 77. At five the fixed point equation
after division by five gives
$$
       \frac{\mathcal D}{5\cdot 2^N}m'\equiv w=1\bmod5
$$
since the coefficient is $59/4=1\bmod5$. This also shows the
reduced denominator is a unit there. The path tests therefore apply
to the actual rational residues, not just an arbitrary modular
solution.

Trace backwards from that terminal triple. Beyond the initial
checkpoint A, the checkpoint domain is determined by the phase
alone (B,C,D,E have distinct phases). Thus all choices through
a fixed outer stretch can be made before the counts are known
provided the outer count string is fixed with enough lookahead
and the stretch stays away from the initial checkpoint. In reverse
order each full transition is seven fours, a three and possibly
one more four, decided by the gap to the following three.

Group 12 complete transitions at a time, starting just inside the
terminal three. Each group has 96 to 108 levels. At any specified
outer triple there are at least $4^{12}$ paths across a group by
the verified minimum multiplicities. The number of inner triples
times the number of possible values of $\sum p$ is at most
$$
                 26635(4\cdot108+1)<4^{12}.
$$
Retain two paths with the same inner triple and same $\sum p$.
They differ in placements since a fixed placement determines
the inverse edge. Continue from this common triple. Fix any
remaining innermost portion, of 16 to 115 levels. This constructs
independent bits on the full groups. Choices in one group do not
alter either endpoint triple or the bit and odd counts on either
flank. Each flank separately determines the bit by its marker
positions. When several count pairs share outer transitions,
use identical choices there, for example by a fixed ordering of
all admissible path pairs.

## 2. Sparse switches with variable increments

Stop after $G$ full groups from outside, so $D=1+\Theta(G)$
counts the exposed levels. Use the forced outer counts above.
The modulus $M=2^K3^F$ is fixed: $K$ counts left bits and $F$
counts right ones after adding $O,H$. In what follows all bits except a sparse set
may be prescribed arbitrarily. Count from the inside of these $G$
groups, reserving groups $250000,500000,750000,\ldots$.
There are $\asymp D$ reserved bits. We will use this freedom to
obtain spacing independently of CRT success.

Apply the [two-shift calculation](Drop-switch-lifts.md#1-a-common-modulus-and-independent-switches)
to the normalized residue modulo $385M$, prescribing $1\bmod385$.
In the two bracketed inverses of that calculation multiply the
arguments being inverted by 385 and add the constant
$[M^{-1}]_{385}/385$ to the normalized sum. This follows by
multiplying by $385M$ and reducing at the three coprime factors.

For a reserved group $i$, numbered from inside out, write
$\Delta_i,\Gamma_i$ for changes in the integer numerator offsets
of its left and right words. Each is nonzero: at a fixed length
and odd count the offset determines the initial binary residue
and hence all bits. Their magnitudes are below $2^{5000}$ since
a flank has at most $17\cdot108$ bits and an offset of length $k$
is below $3^k$. Write $x_i,y_i$ for its two shifts on the circle.
The order of $x_i$ is $2^{e_i}$, where $e_i$ is the number of
left bits from that group inclusive to the inner cut including
the extra opening, minus $v_2(\Delta_i)$. Hence
$$
                      40000000i<e_i<500000000i.
$$
This uses 192 to 1836 bits per group flank.

For the segment of 250000 groups from $i$ inclusive to $i+1$
exclusive in inside-out order let $k,l$ be left bit and odd
counts and $r,f$ right bit and odd counts. The exact circle
relations are
$$
  b x_{i+1}=a x_i,\qquad d y_{i+1}=c y_i,\qquad
 (a,b,c,d)=(3^l\Delta_{i+1},2^{k'}\Delta_i,
            2^r\Gamma_{i+1},3^{f'}\Gamma_i).
$$
Here $k',f'$ use the segment **excluding** $i$ and **including**
$i+1$. The distinction matters for variable group sizes.
Indeed the left offset change picks up powers of three strictly
inside the group and powers of two strictly outside it. On the
right these roles reverse.

These signed integer tuples form a fixed finite set. We have
$ad-bc\ne0$, since $a/b$ has negative binary valuation and $c/d$
positive. Also $|a/b|>2$: the left slope $3^l/2^k$ is at least
$(9/4)^{250000\cdot96}$, the change from $k$ to $k'$ costs at most
1836 binary places and the offset ratio costs at most 5000.
This uses the real expansion of the left maps in addition to the
two different arithmetic scalings.

## 3. Carrying over the power bound

For precision, here are the changes to the
[common-window argument](Drop-power-lifts.md). Take $T_0$ the
product of the absolute nonzero determinants over the finite
tuple set. For a sufficiently small constant $\epsilon>0$, if
$\|h(x_j+y_j)\|<\epsilon$ at two adjacent indices then
$\|T_0h x_j\|<1/(2\max(|a|+|b|))$. This follows by subtracting
$bc$ times the first sum from $bd$ times the next. Centered
representatives in a good run therefore expand in magnitude by
more than two, through its penultimate index.

For frequencies through $H_*=2^t$, every available range
$[i,10^9 i]$ starting at $i\ge32(t+\lceil\log_2 T_0\rceil+1)$
contains one window of $8t$ switches separating all frequencies
as in that proof. Otherwise $T_0 x_j$ at each window start is
within $2^{-8t+2}$ of a rational of denominator at most $H_*$.
The rational approximants obey the same circle relations by
separation at $H_*^{-2}$ for large $t$. The errors expand by
more than two, but the first is nonzero and at least
$2^{-500000000i}/H_*$ by the order bounds, impossible over the
available transitions.

Take $t=\lfloor D^\sigma\rfloor$ with $\sigma=\epsilon^2/1000$
and $\epsilon<1$. Multiplying starting indices by $10^9+1$ gives
at least $(\ln D)/50$ disjoint windows eventually. The same
bin coding and Hölder estimate give a sum of absolute Fourier
coefficients through $H_*$ of at most
$(1+O(D^{-\epsilon^2/400}))^{8t}-1=o(1)$.
The kernel argument supplies a representative
$$
             H_*^{-1/2}<m/(385M)<3H_*^{-1/2}.
$$
Each layer increases the plain modulus by at most $2^{14}3^{10}$
and the lookahead costs 12. Thus $m$ lies below the plain modulus
even $\lfloor t/100\rfloor$ levels earlier for large $D$.
It is already the least representative there and at every
subsequent cut. We have $\log m=\Theta(D)$ and $m=M^{1-o(1)}$.
This works for every fixing of the unreserved group bits.

## 4. Finite example

Run `python3 experiments/drop_spine_primes.py` and
`python3 experiments/drop_prime_switches.py`.
The second checker uses shorter groups whenever a collision occurs
early. It reconstructs 72 binary choices and an explicit bit mask.
At depth 1001 the resulting 17,158-bit integer is $1\bmod385$.
The floors of the plain modulus divided by the integer are
65, 1362052 and 200842839758 at cuts 999, 1000 and 1001.
Direct division verifies every exposed boundary and each of the
five distance tests. The checker also verifies both shift relations
on the finite groups, including 69 neighboring pairs with different
flank counts. The strict interval test uses the same
open-slope argument as the [previous finite witness](Drop-switch-lifts.md#4-finite-witness).
The mask was located by combining four lists of 18 switches,
using 54-bit downward rounding and two merges cancelling 18
low bits each, then testing the remaining 18 bits. Verification
uses only exact arithmetic.

This checks a finite exterior, not the full asymptotic completion.
The latter, including how to prescribe the nonreserved bits, is
proved [here](Drop-prime-completions.md).
