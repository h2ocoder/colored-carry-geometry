# What individual first-drop distances can conceal

[Prescribing a prime-index chain](Drop-common-landing.md) ·
[The density decoder](Drop-length-decoder.md) ·
[Shared divisors at fixed words](Drop-shared-gaps.md) ·
[The four-bit switch](Drop-gap-distribution.md)

Take successive first drops $x_0\to x_1\to\cdots\to x_t$ and
write $g_i=x_{i-1}-x_i$. The first-drop test restarts at each
boundary. A density over starting integers can reveal the two
preceding spacings in the ordered list of dropping lengths.
Does the same information follow from individual gap divisibilities?

## 1. Three paths with the same divisibility data

In each row both first drops have the indicated ordinary length.

| Length | $x_0$ | $x_1$ | $x_2$ | $g_1$ | $g_2$ | Previous spacings |
|---:|---:|---:|---:|---:|---:|:---:|
| 21 | 143515 | 114943 | 92059 | 28572 | 22884 | 3, 3 |
| 24 | 6902063 | 4145915 | 2490359 | 2756148 | 1655556 | 3, 2 |
| 26 | 9215227 | 8303071 | 7481203 | 912156 | 821868 | 2, 3 |

All six distances are $60\bmod72$. Every pair has **exact gcd 12**.
Each distance has $v_2=2$, $v_3=1$ and $v_5=0$. The ordered
spacing pairs nevertheless cover all three possibilities.

For verification, the shortened words in the three rows are

| Length | First word | Second word |
|---:|:---:|:---:|
| 21 | 1101111010010 | 1111111100000 |
| 24 | 111101010101100 | 110110111010100 |
| 26 | 1101101111010010 | 1111100111101000 |

A 1 stands for $(3x+1)/2$ on odd inputs and a 0 for $x/2$ on
even inputs. Thus a word of $k$ bits with $s$ ones has ordinary
length $k+s$. The gaps above are different integers. Section 5
gives an example of identical integer gaps at a single level.

## 2. Which boundary residues can coexist?

Put $\alpha=\log_2 3$ and prescribe the levels $s_i\ge1$ of
the consecutive first drops. Write $k_i=\lceil s_i\alpha\rceil$.
The levels can all be equal. A prefix with $d$ ones and $j$
bits has height $d\alpha-j$. We use the word “positive” for a
prefix whose every nonempty partial height is positive.

Choose integers $u,v\ge1$ and $B\ge1$ with $\gcd(B,6)=1$.
Set $M=2^u3^v B$. For a residue $a\bmod2^u$ the first $u$
shortened parity bits are determined by $a$. Write $\mathcal A_u$
for the classes whose $u$ bits form a positive prefix.

**Boundary theorem.** There is an integer $m=m(B)=O(\log^2(2B))$,
specified below, such that the following holds if for every $i$

$$
 s_i\ge u+3m+v,\qquad k_i-s_i\ge u+m+7v.                    \tag{1}
$$

Prescribe any residues $z_0,\ldots,z_t\bmod M$. Infinitely many
positive starts realize the prescribed first drops and
$x_i\equiv z_i\bmod M$ for all $i$ if and only if

$$
 \begin{aligned}
 z_i\bmod 2^u&\in\mathcal A_u &&(0\le i<t),\\
 z_i&\not\equiv0\bmod 3 &&(1\le i\le t).
 \end{aligned}                                               \tag{2}
$$

In particular there are no restrictions at $B$ in this range.
The level thresholds are independent of the number of drops.

For a choice of $m$, take $m(1)=0$. For $B>1$ put
$L=1+\lceil\log_{16} B\rceil$ and use the smaller of $B-1$ and

$$
 L\left(1+\left\lceil
 \frac{\log(B-1)}{-\log\cos(\pi/44)}
 \right\rceil\right).
$$

The first bound is often simpler for small moduli. The second
shows, for instance, that fixed $u,v$ allow every
$B\le\exp(c\sqrt{\min s_i})$ prime to six for an absolute
$c>0$ and all sufficiently large $\min s_i$.

### Proof

**Necessity.** The affine map of a word with $d$ ones in $j$
bits has the form $(3^d x+C)/2^j$, with $C\ge0$. A proper
prefix of negative height has slope below one and would produce
an earlier drop for every sufficiently large local start.
Nonempty height zero is impossible by unique factorization.
Every prior first drop lands at least halfway up its local
start, so the local boundary values grow without bound with
$x_0$ for each fixed list of levels. The first $u$ bits are a
proper prefix by (1), proving the first restriction. After an
odd step the state is prime to three, and subsequent halvings
preserve this property, which proves the second.

**A terminal word for any ternary unit.** Fix the desired
$z_i\bmod3^v$. We construct a suffix of exactly $8v$ bits
with $v$ ones whose output modulo $3^v$ is $z_i$ regardless of
its input, with division by two understood modulo $3^v$.
Every nonempty terminal segment of this suffix has height
at most $-1$.

Indeed a block consisting of a 1 followed by $d-1$ zeros
acts as $y\mapsto(3y+1)/2^d$. For a desired unit $r\bmod3^e$
choose $3\le d\le8$ with $2^dr\equiv1\bmod3$. If $e>1$ choose
it so that $2^dr\equiv4$ or $7\bmod9$. This is possible
because the six powers in that range run through the six units
modulo nine. Then the required input
$(2^dr-1)/3\bmod3^{e-1}$ is again a unit for $e>1$.
Proceed backwards $v$ times, then pad the resulting word on
the left with zeros to reach length $8v$. Each block has height
$\alpha-d<-1$ and each nonempty proper suffix of a block
has height at most $-1$. This proves both claims.

**Independent adjustment modulo $B$.** Between the prescribed
prefix and the suffix put $m$ consecutive four-bit choices

$$
                  1101\quad\text{or}\quad1110.
$$

Each has positive partial heights, multiplier $27/16$ and
offset numerator 23 or 19 over 16. After these choices insert
all remaining ones followed by all remaining zeros, before
the suffix. If the prescribed prefix has $d$ ones, the two
remaining counts are $s_i-d-3m-v$ and
$k_i-s_i-(u-d)-m-7v$, both nonnegative by (1).
The complete word has height $s_i\alpha-k_i\in(-1,0)$.
Every proper prefix before or within the suffix is positive
in height, since the omitted terminal segment of the suffix
has height at most $-1$ when the cut is at the suffix entrance
or later. For earlier cuts, positivity follows from the
positive initial bits and four-bit choices, then the rise
and fall of the sorted middle section between positive heights.

For a fixed input modulo $B$, switching the $j$th four from
one orientation to the other changes the output by a unit
$c_j$ modulo $B$. The changes add independently. They equal
$\pm 4/16$ times the common slope of the word after that four,
using the same sign for every switch, so
$27c_{j+1}\equiv16c_j\bmod B$.

Here are two bounds ensuring the resulting subset sums cover
every residue. For $m=B-1$, each new unit increases the size
of a nonempty proper subset of attainable sums by at least one
upon adjoining its translate. Otherwise the subset would be
invariant under translation by a generator of the whole group.

For the logarithmic bound, give the two choices equal independent
weights. For each nonzero frequency $f\bmod B$, let $y_j$ be the
signed representative of $fc_j$ with $|y_j|\le B/2$. It is nonzero
even when $f$ is not a unit. If all $L$ consecutive representatives
had magnitude below $B/44$, the congruences
$27y_{j+1}\equiv16y_j\bmod B$ would be integer equalities.
The last representative would be divisible by $16^{L-1}\ge B$,
a contradiction. Thus the absolute value of the Fourier coefficient
of the random output is

$$
 \prod_j |\cos(\pi y_j/B)|
 \le \cos(\pi/44)^{\lfloor m/L\rfloor}.
$$

For the second choice of $m$, multiplying this bound by $B-1$
gives a number below one. By Fourier inversion every residue
has positive probability. This is the unrestricted-switch
version of the [earlier argument](Drop-gap-distribution.md).
In particular we can send $z_{i-1}$ to $z_i$ modulo $B$,
independently in each word.

**One orbit.** Concatenate the selected words. They determine
one class of initial starts modulo $2^{\sum k_i}$, by the usual
parity lift. The two lifts at each step yield inputs differing
by an odd number at the next parity test. Along that progression
all sufficiently large starts realize the actual first drops,
since proper prefixes expand and complete words contract.
At the prescribed boundaries the binary prefixes supply the
desired residues modulo $2^u$ except at $x_t$, and the terminal
words supply the desired residues modulo $3^v$ except at $x_0$.

One increment in the progression adds $2^{\sum k_i}$ at $x_0$
and $3^{\sum s_i}$ at $x_t$. The former is invertible modulo
$3^v B$, the latter modulo $2^u$. The Chinese remainder theorem
therefore imposes $x_0\equiv z_0\bmod 3^vB$ and
$x_t\equiv z_t\bmod2^u$ simultaneously on infinitely many
members. The intervening residues modulo $B$ now follow by
construction. $\square$

### A uniform lower bound on the conditional probability

Let $W_j$ count the infinite first-drop families at level $j$,
and write $A=\alpha-1$, $p=1/\alpha$, $q=1-p$. Choose an integer
$r$ satisfying

$$
 r\ge u+3m+v,\qquad Ar\ge u+m+7v .
$$

For $s_i>r$ throughout, sample $x_0$ uniformly through $X$
conditional on the prescribed levels, and take $X\to\infty$.
For **every** residue list satisfying (2), the resulting probability
of the full list is at least

$$
 \boxed{\frac1M\prod_{i=1}^t\frac{W_{s_i-r}}{W_{s_i}}
       \ \ge\ \frac1M\big(c_0(pq^A)^r\big)^t}                 \tag{3}
$$

for an absolute $c_0>0$. With fixed modulus and fixed number of
drops this is bounded away from zero independently of the levels.
The bound can be small and decreases with the number of tests.

**Proof.** In a word at level $s=s_i$, insert any level-$(s-r)$
word with its last zero deleted between the four-bit choices
and the sorted filler. This inserts $s-r$ ones and
$\lfloor A(s-r)\rfloor$ zeros. It has positive partial heights
and positive total height. If the original prefix had $d$ ones,
the new sorted filler requires

$$
 \begin{aligned}
 &r-d-3m-v &&\text{ones},\\
 &\lceil As\rceil-\lfloor A(s-r)\rfloor-(u-d)-m-7v
           &&\text{zeros}.
 \end{aligned}
$$

The first count is at least $r-u-3m-v$. The second is at least
$Ar-u-m-7v$. Both are nonnegative, and the earlier height
argument still applies. The counts of ones and zeros following
the switches are unchanged, so the slope of that part of the
word is unchanged. The insertion can alter its offset, but
the same switch increments still cover every residue modulo $B$.
Different insertions remain distinct at their fixed positions,
so this gives at least $W_{s-r}$ possible words per block.

Each tuple of admissible words occupies a tail of a single
starting class modulo $2^{\sum k_i}$. Different tuples give
disjoint classes, hence have equal conditional weight in the
limit. Finite exceptional tuples have zero weight. In each
constructed tuple exactly one progression index modulo $M$
meets the remaining initial and terminal tests by the Chinese
remainder theorem. This proves the first bound.

By [the positive walk estimate, §4](Drop-ternary-phases.md),
$W_j p^j q^{\lfloor Aj\rfloor}\asymp j^{-3/2}$ with absolute
comparison constants. They extend to all $j\ge1$ because the
word with all ones first always works as an infinite family.
Consequently $W_j\asymp (pq^A)^{-j}j^{-3/2}$. Taking the ratio
at $j=s-r$ and $j=s$ gives the second bound since
$(s/(s-r))^{3/2}\ge1$. $\square$

## 3. Consequences for individual gap tests

Under (1), every ordered gap pattern modulo $B$ is possible.
Choose any $z_0\bmod B$, then set $z_i$ by subtracting each
desired gap. In particular for any finite set of primes $p\ge5$
one can prescribe **all** $v_p(g_i)$ independently up to any
fixed bound $e_p$. Take $B=\prod p^{e_p+1}$ and prescribe the
residues of the gaps by the Chinese remainder theorem.

Likewise any ordered sequence of valuations $b_i=v_3(g_i)$
in $0,\ldots,v-1$ is possible. Begin at any unit modulo $3^v$.
For $b_i=0$ choose the opposite nonzero residue modulo three.
For $b_i\ge1$ add $3^{b_i}$ to the preceding residue. Each
new value is a unit, and the differences have the chosen
orders. These choices are independent of the tests at $B$.

At two, any **constant** valuation $a\ge2$ works with $u=a+1$.
Use alternating initial prefixes $1^a0$ and $1^{a+1}$,
including a virtual last prefix for $x_t$. They are positive
because $a(\alpha-1)>1$. The parity lift says that agreement
through the first $a$ bits and disagreement at the next bit
means precisely $v_2(g_i)=a$.

Consequently no fixed finite list of prime tests can distinguish
all the preceding spacing pairs on arbitrary individual orbits.
Even if the observer reads exact valuations at those primes,
one may fix the same valuations on arbitrarily long finite
lists in every sufficiently large level. Every open phase
interval contains arbitrarily large levels by irrational rotation,
so this includes all three spacing patterns of
[the density theorem](Drop-length-decoder.md).

There is also a statistical obstruction for a fixed sample size.
Choose two sufficiently large same-level experiments with different
preceding spacing pairs. Give each experiment prior probability
$1/2$. They share a single prescribed valuation pattern of positive
probability under each, for example $v_2=2$ and all tested odd
valuations zero on every gap. By (3) each experiment gives this
observation probability at least $\eta=M^{-1}(c_0(pq^A)^r)^t$,
using enough precision to test the indicated valuations.
Every decision rule seeing only those valuations therefore has
average error at least $\eta/2$, even with randomization. This
bound does not preclude recovery from growing samples.

## 4. A binary obstruction that survives

Under the size condition (1), for prescribed $a_i\in\{2,\ldots,u-1\}$, the precise test for
infinitely many realizations of $v_2(g_i)=a_i$ is that we can
choose $t$ positive $u$-bit prefixes and one arbitrary final
$u$-bit prefix with successive common-prefix lengths exactly
$a_i$. This follows directly from (2) and parity lifting.

For example, all patterns drawn from $2,5,8,11,\ldots$ below $u$
are possible. Start with all ones. At each transition toggle
the bit at position $a_i+1$, numbering from one. The possible
zeros are confined to positions $3,6,9,\ldots$. Every prefix of
length $j$ then has at least $2j/3$ ones, giving positive height
because $2\alpha>3$.

In contrast, the pattern **3, 2, 3** is impossible for the first
three gaps of four consecutive odd-start drops of ordinary lengths
at least eight. A start of such a drop must begin with 11, and
the prefix 1100 would already drop in six ordinary steps.
Indeed the first two bits 10 give $(3x+1)/4<x$ for $x>1$,
and 1100 gives $(9x+5)/16<x$. Two beginnings agreeing through
three bits but differing on the fourth must therefore both
begin with 111. The two outer valuations of 3 force the middle
two starts to agree through at least three bits, contradicting
the intervening valuation 2. This obstruction holds on each
actual orbit without an asymptotic qualification.

## 5. Identical integer distances at one level

The words $A=1101111111100000$ and $B'=1111101001011100$
both give infinite families at level 10, ordinary length 26.
For $U=65536$, $V=59049$, $D=U-V=6487$ their offset
numerators satisfy

$$
 C_A=83245,\qquad C_{B'}=109193=C_A+4D.
$$

Thus their affine maps satisfy $F_{B'}(x+4)=F_A(x)+4$.
Whenever the first word occurs, the shifted affine value
is integral. This selects exactly the required second parity
word since $V$ is odd and each word occupies one class
modulo $U$. Its proper prefixes expand and the difference
of start and destination is unchanged. Repeating this argument
proves that any finite repetition of $A$ has a companion
repetition of $B'$ starting four higher, with the entire list
of integer distances identical.

| First start | First destination | Second destination | Distances |
|---:|---:|---:|---|
| 461475611 | 415797019 | 374639866 | 45678592, 41157153 |
| 461475615 | 415797023 | 374639870 | 45678592, 41157153 |

This example prevents unique reconstruction of the parity word
from integer gaps alone. It does not settle whether unbounded
integer gap data identify a different level. The modular
construction in §2 also does not rule out information obtained
from numerical sizes or a growing collection of prime tests.
All the examples use finite sequences of actual drops, so none
can exclude a cycle whose minimum has no drop.
