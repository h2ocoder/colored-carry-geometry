# A positive fraction of visits beyond the factor-four band

[Exact checker](../experiments/cycle_phase_refine.py) ·
[Nominal blocks](Cycle-four-band.md) · [Phase estimates](Cycle-phase-pair.md) ·
[Reverse norm bound](Cycle-reverse-norm.md)

Let $m$ be the minimum of a positive integer Collatz cycle,
$s$ the number of odd visits in its least period and $H_R$ the
number of these above $Rm$. Let $N$ count the halvings in the
shortened map, which includes one halving per step.

**Computer-assisted theorem.** Assume $m\ge2^{71}$ and either
$s\le2^{16384}$ or $m\le2^{32781}$. Each row holds independently.

| $R$ | Period range | Conclusion |
|---:|---:|---|
| 4.10 | $s\ge2^{81}$ | $H_R>s/100000$ |
| 4.20 | $s\ge2^{800}$ | $H_R>s/100000$ |
| 4.25 | $s\ge2^{2100}$ | $H_R>s/100000$ |

The thresholds apply to the odd period. The first row in fact
works for $s>1829681940631246031879579$. These are necessary
excursions. No assumption on the largest state is used.

The main change is local. An odd state just above $4m$ can move
one decision into the preceding block. We determine the two
affected blocks and count their joint possibilities. The backward
argument needs care because two of the eight possibilities give
the same residue modulo 27.

## 1. Locations that can receive an extra odd decision

Use the nominal blocks of [the factor-four proof](Cycle-four-band.md),
§§1–2. These are defined for an arbitrary positive cycle. Write
$\beta=\log_2(3/2)$ and $p=N-s>\beta s$. Each of $p$ blocks
has length two or three, with one or two nominal odd inputs
respectively. For the first nominal odd input $x_i$ in a block,
its phase is
$$
 \theta=\{\log_2(x_i/m)\}/\beta\in[0,1).
$$
Moving $j$ blocks from a reference boundary gives
$$
 \theta_j=\theta+S_j-j/\beta+\epsilon_j,\qquad
 |\epsilon_j|\le 2|j|/2^{71},
$$
where $S_j$ is the signed nominal odd count. The block before
$\theta_j$ has length $1+S_j-S_{j-1}$. A boundary with first
nominal odd input $\le4m$ has actual value $y=2m(3/2)^\theta$.
It lies after the preceding actual odd decision and no later
than the first nominal one. Thus two such cuts enclose exactly
the intervening nominal inputs, even if some intermediate
blocks do not have their nominal counts.

Use $e=611,1205,1497$ for $R=4.10,4.20,4.25$ respectively.
Set $E=e/10000$. The integer checker verifies
$\log_{3/2}(R/4)<E-10^{-4}$. An odd input with
$4m<x\le Rm$ therefore has fractional log height below
$\beta(E-10^{-4})$. It must be the first nominal input in
a block, since a second one has fractional log height at least
$\beta$. Its block phase is below $E-10^{-4}$. At such an index
the preceding block has length two and the current block has
length three. Indeed $1/\beta$ lies between $1.70$ and $1.71$,
so the incoming odd count is one and the outgoing count two by
the phase identity. These two-block pairs cannot overlap.

Write $q_i=t_i+\lfloor\log_2(x_i/m)\rfloor$ for the nominal time
attached to the actual odd time $t_i$. In the case just described,
$t_i=q_i-2$, immediately before the current block, which starts
at $q_i-1$. If all inputs of the pair are at most $Rm$, away
from the outliers discussed below, the possible joint words are

| Location of $x_i$ | First two decisions | Next three decisions |
|---|---|---|
| $x_i\le4m$ | 10 or 01 | 110, 101 or 011 |
| $4m<x_i\le Rm$ | 11 | 001 or 010 |

In the second row the preceding odd input must precede $q_i-2$
and still belong to the length-two block. The second odd input
of the current block has nominal time $q_i+1$ and cannot be
above $4m$ by its fractional log height. This gives the table.
Each clean joint word has length five and three odd decisions.

## 2. Counting by the middle, future and past

Use consecutive strings $r,v,w$ with the reference between $v$
and $w$. Require all four cuts, including the ends, to have first
nominal input $\le4m$. Fix a length pattern and a collection of
disjoint eligible pairs inside the three strings covering every
possible move of an input in $(4m,Rm]$. The collection is common
to all visits being compared. A move across a cut is excluded by
the cut condition. Merge each eligible pair for counting. Where
necessary, record specific damaged units and their exact words,
as specified in §3. All claims here compare visits with those
records fixed. The totals of odd inputs in each of $r,v,w$
are still their nominal totals by the cuts.

Let $A,B$ count the nominal length-two and length-three blocks
of $r$. Let $V,W$ be the ordinary products of 2 and 3 for
$v,w$ using nominal lengths. Let $g$ count eligible pairs in $r$
and $h$ those in $v,w$ together. Take the separation test and
multiplicities $U,T$ from [the phase proof](Cycle-phase-pair.md),
§3, with the error estimates specified below.

Then the number $Z$ of visits under comparison satisfies
$$
 Z^3\le (VW)^2 (8/3)^A(27/7)^B
              (16/9)^h(1.638)^{3g}UT .                         \tag{1}
$$
Each clean pair in $v,w$ multiplies the ordinary count by
$8/6$. Only the sizes of these two word sets enter the
[reverse norm argument](Cycle-reverse-norm.md), equation (3).

For $r$ first group by which clean eligible pairs take the
second row of the table. This step matters. The two joint
words 01011 and 11001 have affine numerators 58 and 31,
equal modulo 27. In the first row we can instead read the
two ordinary blocks separately. In the second row the 11
block is fixed, while 001 and 010 have numerators 4 and 2,
distinct modulo three with distinct nonzero ordered
differences. Thus the [backward count](Cycle-four-band.md),
§3, works at each constituent block of a fixed group. A
fixed word with any fixed odd count contributes a factor
of one, including at a damaged unit.

In the cube bound for this group each second-row occurrence
therefore replaces $(8/3)(27/7)$ by $8/3$. Take cube roots
and sum over all groups. This costs at most
$1+(7/27)^{1/3}<1.638$ per eligible pair in $r$. A damaged
unit contributes no choice and may be bounded by its ordinary
factors. This proves (1).

## 3. The long-period estimate

Suppose $H_R\le s/K$ with $K=100000$. Write an outlier for
a nominal odd visit above $Rm$. Use $b,a,b$ blocks for $r,v,w$,
put $n=a+b$, $l=n+b\le20000$. Discard a reference if at
one of the four cuts the phase is below $E$ or the first
nominal input is an outlier. This ensures the required cuts.
At least $zs$ references remain, where
$$
 z=0.5849(1-4(E+1/50000))-4/K .
$$
Indeed the [rotation estimate](Cycle-phase-pair.md), §2,
applied to the complement, bounds the fraction of block phases
below $E$ by $E+1/50000$. This estimate uses nominal phases,
so it also applies in the presence of outliers.

Assume $m\le C$. Use $L(n)=n+\lfloor n/\beta\rfloor$ and
$H=\lceil4C/2^{L(n)}\rceil\le10^6$. Partition by the rotation
thresholds and these $H$ equal intervals as in §§2 and 5 of
the factor-four proof. This gives at most $H+l$ cells fixing
all nominal block lengths. In each cell the diameter in $y$
is at most $\lfloor0.31\cdot2^{L(n)}\rfloor$. The checker
uses the same separation witnesses and $U=T=1$ as there.
They apply since for the middle affine numerator $C_v$ we
still have $0\le C_v/2^{L_v}\le O_v$ by the end value
$y<3m$ and the odd inputs being at least $m$. Here and below
$L_i,O_i$ denote length and odd count of a string.

To obtain a common set of eligible pairs in one cell, use
the ideal rotation at its left endpoint. The ideal phase
at each location is nondecreasing through the cell, since
all the ceiling counts $S_i$ are fixed. The single adjustment
of the reference phase in §2 of the factor-four proof and
the accumulated errors change any ideal phase by at most
$2\cdot10^{-12}$ in absolute value. Thus it suffices to mark
positions with ideal phase below $E$ at the left endpoint.
Every such internal position is preceded by length two and
followed by length three, by the same phase calculation as
above. Endpoints at cuts need no mark. On $j$ consecutive
positions there are at most $F(j,e)$ marks, where $F(j,e)$
is the maximum count of
$$
 \{iQ/P\},\quad 0\le i<j,\quad P=643173071355,\quad Q=2^{40}
$$
in a closed circular arc of length $e/10000+10^6/P$.
Here $P/Q<\beta<(P+1)/Q$. The added width exceeds the
total rotation error on up to 20000 positions, even allowing
the accumulated phase corrections. The checker sorts the
residues and uses a sliding interval. Hence $g\le F(b,e)$
and $h\le F(n,e)$ in (1).

A unit is a merged eligible pair or a remaining single block.
Mark a unit as damaged if any outlier occurs there either
nominally or at its actual time. Each outlier marks at most
two underlying blocks in one full period. Every input
$\le Rm$ stays inside its own unit, since any one-block move
is covered by a merger. Thus all undamaged units obey the
ordinary rules or the table. Among qualifying references the
mean number of damaged units in the string is at most
$2l/(Kz)$ by counting incidences before merging.

For each damaged unit record the actual binary word, at
most 32 choices. Give a record with $t$ damaged units weight
$2^{-20t}$. Their total weight in one cell is at most
$(1+32\cdot2^{-20})^l$. Let $G$ be the cube-root upper
bound from (1), using the bounds on $g,h$ just given,
$U=T=1$, and replacing length-three counts in $r$ and $vw$
by their respective maxima $\lfloor j/\beta\rfloor+1-j$
for $j=b,n$. Both replacements increase the upper bound.
Jensen's inequality on the weights over the qualifying
references gives
$$
 s\le (H+l)G\,2^{l(48/2^{20}+40/(Kz))}/z,                    \tag{2}
$$
since $\ln 2>2/3$. We round up the exponent and the cube root.

## 4. A smaller period bound from one cell

For $R=4.10$ after (2) we work at $s<2^{220}$. Take $b+j,a,b$
blocks in $r,v,w$ respectively with $n=a+b$ and $l=n+b+j$.
Use the rational thresholds $\{iQ/P\}$ for $-n-j\le i\le b$
and trim cells by $10^6/P$ at both ends. The inequality
$$
 20000\left(\frac{Q}{P(P+1)}+\frac2{2^{71}}\right)
       +2\cdot10^{-12}<10^6/P
$$
validates the trimmed recipe of §2 of the phase proof here.
For a cell with trimmed endpoints $d/P,f/P$, use any
subinterval starting at $d/P$ with width $u/P\le(f-d)/P$.
Mark an eligible index $i$ if $\{(d-iQ)/P\}<E$, and require
that all four cuts be ineligible. This works by the same
left-endpoint argument, with the trim error below $10^{-4}$.

Discard a reference in this interval if any of the $l$ blocks
or the first block following them contains a nominal outlier.
No earlier or later odd input can enter this window by the
ordering at the two end cuts. A single outlier can remove
at most
$$
 c=F(l+1,\lceil10000u/P\rceil)
$$
such references. The possible references for one outlier
lie within $l+1$ consecutive blocks and their phases follow
the rotation with the error absorbed by the added arc width.
The remaining count thus satisfies
$$
 Z\ge s\left(\frac{50000u-P}{50000Q}-\frac cK\right).          \tag{3}
$$
Only positive parenthesized bounds are used.

Now the words are all clean. Use diameter
$X=\lfloor0.812Cu(2P+f)/(2P^2)\rfloor$ as in §2 of the phase
proof. Use the exact separation test in its §3 with error
$\lfloor (15a/16)2^{L_v}\rfloor$. For a merged unit its
numerator spread after division is at most $35/32$, since
the eight numerators lie between 23 and 58. This is at most
twice the former single-block allowance $5/8$. Every suffix
after a complete unit has slope at most $3/2$ because its
start and endpoint are boundaries in $[2m,3m)$ and its
additive term is nonnegative. This gives the stated error.
The two multiplicities in (1) are
$$
 D=\lfloor X/2^{L_w}\rfloor,\qquad U=1+\lfloor2D/3^{O_v}\rfloor,
 \qquad T=1+\lfloor X/3^{O_v+O_r}\rfloor.
$$
The checker combines (1) and (3) at several widths. Every
successful choice supplies an upper bound on $s$.

## 5. Closing the bounds

Start with $C=2^{32781}$, using $2m<8230s^2$ for
$s\le2^{16384}$ from the [period estimates](Cycle-product-band.md).
If $C$ is assumed directly, the first use of (2) still gives
$s<2^{16384}$. Each new cap $s\le S$ permits an update to
$C=4115 S^2$. At most 700 bits of $S$, use instead the
[determinant-one update](Cycle-four-band.md), §6, with
$0.348$ in place of $3/8$ by the reciprocal average in the
phase proof, §1. The average applies to all cycles since
it uses only the phase increments modulo one.

The bound on $H_R$ assumed for a smaller $R$ implies the
same bound at every larger $R$. Thus we can start each new
stage at the preceding period cutoff. The integer results are

| $R$ | Inequality | Number of updates | Result |
|---:|---|---:|---|
| 4.25 | (2) | 470 | $s<2^{2100}$ |
| 4.20 | (2) | 160 | $s<2^{800}$ |
| 4.10 | (2) | 57 | $s<2^{220}$ |
| 4.10 | (1) and (3) | 45 | $s\le1829681940631246031879579$ |

The final line uses the triples $(n,b,j)$ stored in the
checker. For each it recomputes the phase cells, separation,
multiplicities and integer count comparisons. Run the following
from the repository root using Python 3.10 or later with
assertions enabled.

~~~bash
python3 experiments/cycle_four_band.py
python3 experiments/cycle_phase_refine.py
~~~
