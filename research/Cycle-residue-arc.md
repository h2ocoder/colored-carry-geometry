# Excluding all 31 period pairs in the factor-four band

[Exact checker](../experiments/cycle_residue_arc.py) · [Earlier list](../experiments/cycle_phase_pair.csv) · [Phase intervals](Cycle-phase-pair.md) · [Long periods](Cycle-four-band.md)

Use the shortened Collatz map $T$ with one halving in each
step. On a positive integer cycle let $m$ be the minimum and
$M$ the largest odd state. In one least period let $s$ count
odd decisions and $N$ count all steps.

**Computer-assisted theorem.** Under
$$
 m\ge 2^{71},\qquad s\le2^{16384}\ \text{or}\ m\le2^{32781}
$$
where the lower bound on $m$ is required in both cases,
$$
 \boxed{M>4m.}
$$

The [long-period bound](Cycle-four-band.md) and the
[phase sieve](Cycle-phase-pair.md) reduce $M\le4m$ to 31
triples $(s,N,m_0)$ with $m<m_0$. We exclude all of them
here. Each row is tested separately, even the eight that
can already be excluded by coprimality.

For a cycle each state has both a past and a future. The
binary steps in its past prescribe its current residue modulo
a power of three. A small interval of heights occupies only
a short arc of the residue circle once we look back far
enough. We count how many histories could land in *any*
such arc. This count is smaller than the number of distinct
states the cycle must place there.

## 1. A required number of visits

Assume $M\le4m$. We use the [block construction](Cycle-four-band.md)
and [phase estimates](Cycle-phase-pair.md), §§1–2. Set
$P=643173071355$ and $Q=2^{40}$. Each block boundary
has a distinct integer input $y=2m(3/2)^\theta$ with
$0\le\theta<1$. Fix $n\le128$. Partition the unit interval
at the fractional parts of $iQ/P$ for $-n\le i\le0$,
including both endpoints. Trim $10^6/P$ from each end of
a cell and write $[l/P,h/P)$ for the resulting interval.

For any boundary in this interval the preceding $n$ blocks
have the same length pattern. Their odd counts in forward
order are the consecutive differences of
$$
 S_i=\left\lceil(iQ-l)/P\right\rceil,\qquad -n\le i\le0.
$$
Write these differences as $t_1,\dots,t_n$.
Block $j$ has length $t_j+1$, where $t_j=1$ or $2$.
The number $Z$ of distinct boundary inputs in the interval
and their diameter satisfy
$$
 Z>\frac{s(50000(h-l)-P)}{50000Q},\qquad
 \max y-\min y\le X=
 \left\lfloor\frac{812m_0(2P+h)(h-l)}{2000P^2}\right\rfloor .       \tag{1}
$$
The first inequality is the phase population bound. The
second follows from the derivative of the boundary value
with respect to phase, with $m<m_0$.

## 2. A bound from incoming residues

A block with input $x$ and output $x'$ obeys
$$
 2^{t_j+1}x'=3^{t_j}x+C_j,\qquad
 C_j\in
 \begin{cases}
 \{1,2\}&t_j=1,\\
 \{5,7,10\}&t_j=2.
 \end{cases}
$$
Indeed the possible binary decisions are $10,01$ in the
first case and $110,101,011$ in the second.
Define
$$
 q=3^{\sum_j t_j},\quad
 A_j=\sum_{k>j}t_k,\quad L_j=\sum_{k\ge j}(t_k+1).
$$
Composition, followed by reduction modulo $q$, gives
$$
 y\equiv\sum_{j=1}^n C_j 3^{A_j} 2^{-L_j}\pmod q .              \tag{2}
$$
The unknown integer before the window vanishes because its
coefficient contains all the factors of three. Every test
has $X<q$. Thus distinct $y$ in the cell have distinct
residues and one history can account for at most one of them.

Choose any subset $I$ of the positions. Fix every symbol
outside $I$. The contribution from those positions translates
the possible residues in (2) by a constant. The least $C_j$
at each position in $I$ can likewise be subtracted. We are
left with
$$
 \sum_{j\in I} c_j 3^{A_j}2^{-L_j}\pmod q,\qquad
 c_j\in\{0,1\}\text{ or }\{0,2,5\}.
$$
Let $K$ be an upper bound on the maximum number of these
sums, counted with multiplicity, in any closed circular arc
of diameter $X$ in the sense of a projected interval $[a,a+X]$.
Then
$$
 \boxed{Z\le K\prod_{j\notin I}(t_j+1).}                      \tag{3}
$$
We allow every combination of the outside symbols. Even if
only a small fraction are realized, (3) remains an upper bound.

## 3. The integer certificate

Take $G=2^{31}$. Map each individual summand, represented
by its least nonnegative residue $u$, to $\lfloor Gu/q\rfloor$.
Add the chosen grid coordinates modulo $G$. An arc of
length $X$ maps into a translated arc of length at most
$$
 D=\lfloor GX/q\rfloor+|I|.
$$
To see this, lift the true sums into one interval on the real
line by adding multiples of $q$. The grid sums can be lifted
with the corresponding multiples of $G$. The total rounding
error is one-sided and less than $|I|$ grid units. All lifted
grid sums are integers.

Sort the grid sums with multiplicity as $a_0,\ldots,a_{b-1}$
and extend periodically by $a_{i+b}=a_i+G$. The test
$$
 a_{i+K}-a_i>D\qquad(0\le i<b)
$$
proves the required bound on $K$, including arcs crossing
zero. The checker takes $K$ to be the largest integer making
(3) smaller than the minimum integer population in (1).
It verifies the test at every position. The 32-bit unsigned
operations are exact because all modular operands are below
$G$, and before reduction every sum and wrapped grid coordinate
is at most $2G-1$. Larger quantities use Python integers.

For example, in row 1 the odd period is $72\,057\,431\,991$.
The chosen 29 blocks have 50 odd inputs. Among the 13,122
assignments to nine selected positions, at most 12 fit in
any allowed arc modulo $3^{50}$. The other positions have
204,073,344 assignments, so (1) and (3) would give
$$
 2\,599\,396\,982\ \le Z\le\
 12\cdot204\,073\,344=2\,448\,880\,128 .
$$
For row 30 the corresponding bounds are
$514\,736\,991\,609\,572\,234\,745$ and
$505\,998\,046\,235\,809\,382\,400$. No row survives.

## 4. Reproduction and scope

Use Python 3.10 or later with assertions enabled and NumPy
for the last command. The largest grid contains 51,018,336
unsigned integers. The list of subsets is part of the
certificate, with zero-based positions. Its selection needs
no assumption about random residues or typical trajectories.

~~~bash
set -e -o pipefail
python3 experiments/cycle_four_band.py
python3 experiments/cycle_phase_pair.py | cmp - experiments/cycle_phase_pair.csv
python3 experiments/cycle_residue_arc.py
~~~

The argument uses exact closure to guarantee the incoming
integer histories of every visit, including those at the
start of a period. A power that copies the same steps is
never assumed to close. This excludes the bounded-height
case within the specified range. It allows larger excursions.
