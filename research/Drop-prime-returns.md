# The return times of 23 and 83, and the offset at each hit

16 December 2026 · [Exact checker](../experiments/drop_prime_returns.py)
· [Prime phases](Drop-prime-phase.md) · [Prime indices](Drop-prime-indices.md)

The first-drop stride for 19 unshortened steps (12 shortened), $2^{12}-3^7=23\cdot83$, gives
two clocks on a standard paired line. Among low cuts, 23 divides
the unread slope difference every **11 resets**. Both 23 and its
prime-index successor $P(23)=83$ divide it together after **594,
682 or 1276 resets** from a joint hit. This timing does not depend
on placements.

At these hits the residue of the endpoint difference depends on
the offset alone. Even prescribing such residues at **all** the
hits of both primes is possible by choosing placements, with a
sharp common margin of **14 pairs** as in §4. These are assertions about the counts, affine
offsets and open paths. We do not show an integer return.

## 1. Which cuts are hits?

Use a proper cut with $i$ complex nodes remaining, counts
$q_i=\lceil i/g\rceil$, $K=3q_i+i$, $s=2q_i$, and real slope
$\lambda=3^s/2^K$, where $g=\log_2(9/8)$.
Write $\eta=6-1/g$, $\rho=2\eta$, $r_i=\lfloor i\eta\rfloor$
and $\phi=\log_{9/8}\lambda=i\eta-r_i$. Use standard pairs of
placements $(1,2)$ or $(2,1)$ as in the
[phase proof](Drop-phase-lock.md). At a low cut $0<\phi<\rho$
put $x=\phi/\rho$. A reset here means one passage to the next
low pair start.

Put $M=1909$, $D_i=2^K-3^s$, and
$$
 T_i=7i-3q_i=3r_i-11i.
$$
The orders of 2 modulo $23,83,M$ are respectively $11,82,902$.
Since $3^7\equiv2^{12}\pmod M$, we have
$\lambda^7\equiv2^{-T_i}\pmod M$. The seventh power is
invertible on the group of units since $\gcd(7,22\cdot82)=1$.
Thus the three hit conditions $23\mid D_i$, $83\mid D_i$,
$M\mid D_i$ are precisely $T_i\equiv0$ modulo $11,82,902$,
respectively. The arithmetic comes from the relation between
the two powers at length 19. The indexing identity $83=P(23)$
identifies the pair and is not used to derive that relation.

After $k$ resets, the exact number of elapsed pairs and the
new low phase satisfy
$$
 j=\lfloor x+k/\rho\rfloor,\qquad x'=x+k/\rho-j\in(0,1).
$$
Indeed the phase loses $\rho$ per pair and wraps once per reset.
Since $2j$ layers consumed $12j-k$ tokens,
$$
                 T_{i-2j}-T_i=22j-3k.                        \tag{1}
$$
In particular each reset changes $T$ by $-3$ modulo 11.

## 2. The complete first-return list

Start at a low hit of the indicated divisor. Each row gives
the next hit of **that same divisor** among low cuts, as
$(k,j)$ in resets and pairs. Within each row take the applicable
interval in increasing order of $x\in(0,1)$.

| Divisor | Interior partition points, in order | First returns, in order |
|---|---|---|
| 23 | $48-11/\rho$ | $(11,47)$, $(11,48)$ |
| 83 | $305-70/\rho$, $531-122/\rho$ | $(70,304)$, $(192,835)$, $(122,531)$ |
| 1909 | $2964-682/\rho$, $2582-594/\rho$ | $(682,2963)$, $(1276,5545)$, $(594,2582)$ |

The table requires enough proper paired layers for the indicated
return. Boundary equality for $x'=0$ or 1 would force unread
phase 0 or $\rho$ at a candidate pair start. These equalities
can only correspond to zero or two remaining nodes, respectively,
by irrationality. There is no further complete reset across such
an endpoint.

Here is a finite proof of the list. The order-11 condition
requires $11\mid k$. For order 82 it is equivalent to $k=2b$,
$j\equiv4b\bmod41$. For order 902 it is equivalent to $k=22b$,
$j\equiv3b\bmod41$. Alternatively use (1) directly. For increasing
$k$ take $4k\le j\le5k$ satisfying the order condition, and
intersect $(j-k/\rho,j+1-k/\rho)$ with what is left of $(0,1)$.
Record and remove this intersection. The checker verifies exhaustion
at the displayed maxima by exact comparisons. The sign of
$A+B/\rho$ is the sign of
$(12A+B)g-2A$, decidable by comparing integer powers of 9 and 2.

Each listed interval is attainable on arbitrarily long count
words. In fact for $i$ in any fixed class modulo 902, $i\eta$
is equidistributed modulo 902 as $i$ increases. Thus $r_i\bmod902$
is uniform independently of $\phi$ in the limiting distribution.
Multiplication by three permutes residues modulo 902. Consequently
any specified $T_i\bmod902$ occurs with phases in every open
subinterval of $(0,1)$, even on either parity of $i$. Along the
complete count sequence of either parity, the limiting fractions
of low cuts hit by the three divisors are $1/11,1/82,1/902$.
A finite orbit need not sample these proportions.

## 3. Control of the offset within 15, 16 or 17 pairs

Write $C_i$ for the affine offset numerator of the unread word,
so its map is $u\mapsto(3^s u+C_i)/2^K$. At a hit modulo $p$,
$$
                  y-u\equiv 2^{-K} C_i\pmod p                  \tag{2}
$$
for any integral input and output, with $p=23,83$ or $1909$.
No condition that $p$ divide either endpoint is imposed.

**Finite steering theorem.** At a low 23-hit, fixing everything
after the next 15 pairs, their placements realize every residue
of $C_i$ modulo 1909. At a low 83-hit the same assertion holds
with 16 pairs, and at an arbitrary proper pair start with 17 pairs.
In each case the count law must continue through those pairs to a
proper child. These lengths are sharp for **uniform full coverage
modulo 1909 at a single cut in the respective class**. At a hit of just
one prime, §4 asks only for coverage modulo that prime.

To prove this, number the pairs outward to inward from zero.
Let $v=9/8$, $\mu=3^{10}/2^{13}$ and let $P_j$ be the product
of both flank slopes through $j$ pairs, starting at $P_0=1$.
For current counts $b,c$,
$$
       P_{j+1}=P_j v^{b+c+4}/4,\qquad
       \kappa_c=2^{3c+3}/3^{2c+1}.
$$
Changing just that pair from $(1,2)$ to $(2,1)$ adds $45/64$
to its left output and $(45/64)\kappa_c$ to its inverse right
output, by [flank composition](Drop-phase-moduli.md). The
child slope is $\lambda/P_{j+1}$, and the right slope through
$j+1$ pairs is $P_{j+1}/\mu^{j+1}$. Thus the change in $C_i$ is
$$
            2^K(45/64)\,(\lambda-\kappa_c P_{j+1})\mu^{-j-1}.
                                                                    \tag{3}
$$
It is independent of every other choice, so the changes add.
The common factor $2^K(45/64)$ is a unit modulo 1909.
Compute $\lambda\bmod1909$ as $2^{-7^{-1}T_i}$ using the inverse
of 7 modulo 902. Starting with $\{0\}$, repeatedly take the union
of the reachable residues with their translate by the remaining
factor in (3).

The checker enumerates the possible count words by propagating
the open starting slope interval $(1,v)$, or
$(1,(v^6/2)^2)$ at low starts. Each layer of count $b$
requires the starting slope to lie between the accumulated
product of flank slopes and $v$ times that product. Thus each
nonempty open intersection gives a word, and no legal word is
missed. At a low 23-hit take $T_i=0,11,\ldots,891$ modulo 902.
At a low 83-hit take all 11 multiples of 82. In the unrestricted
case test all 902 residues. The entries count cases by
the first pair number at which all 1909 residues are reachable.

| Start | Count words | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|
| Low 23-hit | 8 | 29 | 495 | 132 | 0 | 0 |
| Low 83-hit | 8 | 3 | 72 | 11 | 2 | 0 |
| Arbitrary proper cut | 35 | 1140 | 24507 | 5709 | 211 | 3 |

The sharpness follows from the nonzero final columns for each
horizon and the realizability of every tested word and $T_i$
combination proved in §2. Fixing a different tail only translates
the residue set.

## 4. Simultaneous prescriptions with a sharp 14-pair margin

On any finite proper paired segment, prescribe $C_i$ modulo each
prime at **every low hit of that prime with at least 14 pairs
remaining in the segment**, counting from the hit itself. At a
joint hit prescribe both. All these choices can be realized
simultaneously, with any fixed proper child after the segment.
Equivalently prescribe the endpoint differences by (2).

Mark each requirement separately. Group successive marks less
than 14 pairs apart, including coincident ones. A group contains
at most two marks, since otherwise the same prime would recur
in less than 28 pairs, contradicting §2. Reserve the pairs from
each group's first mark through the 14 pairs starting at its
last mark. These blocks are disjoint. Process them inside out,
so later adjustments cannot change the inner prescriptions.

For a single mark modulo $p$ use (3) modulo $p$ with
$\lambda\equiv1$. The checker verifies full coverage in 14
pairs for every low count word and either prime.

For two marks let $p$ be the outer prime, $p'=1909/p$ the
inner prime and $j<14$ their separation in pairs. Use (3) at
the outer cut for all $j+14$ pairs, omitting the common unit
$2^K(45/64)$. Multiply the first $j$ switch coefficients by
the CRT projector $E$ given by
$$
                  E\equiv1\pmod p,\qquad E\equiv0\pmod{p'}.
$$
Indeed these switches affect only the outer mark. For the last
14 switches the change at the outer cut equals the change at
the inner cut times a fixed unit, by
[offset composition](Drop-reset-transfer.md). This unit depends
only on the lengths and odd counts of the intervening flanks,
which pair swaps preserve. Thus modulo $p$ the subset sums encode
the outer changes, and modulo $p'$ they encode the inner changes,
each up to multiplication by a unit. Full coverage modulo 1909
is therefore sufficient.

For each $j$ intersect the low starting interval in §3 with
$(P_j,P_j(v^6/2)^2)$ to impose the second low phase. In (1) use
$k$ equal to the number of threes among the first $2j$ layers.
The two hit conditions fix $T_i\bmod902$ uniquely since the
orders 11 and 82 are coprime. For **each** choice of outer prime
the checker finds the following cases, all with full coverage.

| Separation $j$ | 0 | 4 | 5 | 8 | 9 | 13 |
|---|---:|---:|---:|---:|---:|---:|
| Count words | 8 | 7 | 3 | 4 | 8 | 13 |

**Sharpness.** Take $i=2201$, $q_i=12953$, a joint low hit.
Allow just 13 pairs starting there and fix the deeper tail.
The checker finds exactly 1887 of the 1909 possible residue pairs.
Changing the fixed tail merely translates this set. Placements
outside the unread block have no effect on its numerator.

For open integer paths the resulting bits can be realized by
parity lifting the whole specified word. On an actual integer
return the input is constrained to be the output of the full
word as well. That additional condition is not supplied by
this construction. Also, endpoint differences of unread
complex blocks need not be first-drop gaps. The timing identity
uses the length-19 stride, not a claim that every such block
is a member of a length-19 family.

Run `python3 experiments/drop_prime_returns.py` from the repository root.
