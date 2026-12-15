# A tensor that remembers the Collatz transition

15 December 2026 · [witnesses and tensor rank](Transition-witnesses.md) · [finite checks](../experiments/transition_tensor.py) · [Lean](../lean/ColoredCarry/Transition.lean)

The [old tensor](Tensor-normal-form.md) lets two labels identify each row independently. Instead, keep the same small residue alphabet at each end of a step, with multiplicities. For the shortened map $T(x)=(3^a x+a)/2$, $a=x\bmod 2$, take $x_{i+1}=T(x_i)$, $r_i=x_i\bmod m$ and $a_i=x_i\bmod2$. Use
$$
 \mathcal T=\sum_{i=0}^{n-1}e_{a_i}\otimes e_{r_i}\otimes e_{r_{i+1}} .
$$
Keep the integer counts before changing fields. Write $E,O$ for the two matrices with inputs as rows and outputs as columns. Unless stated otherwise $m\ge5$ is coprime to six.

The tensor loses time order within each collection of edges. Overlapping blocks provide a separate, more informative observation. For length $k$ use the word $a_i\cdots a_{i+k-1}$ at the first site and $r_i,r_{i+k}$ at the other two, taking every $0\le i\le n-k$. There is no wrap at an interval boundary unless explicitly requested.

## 1. An alternating walk forced by the affine rule

At a given input $r$ only $E_{r,f_0(r)}=e_r$ and $O_{r,f_1(r)}=o_r$ can be nonzero, with $f_0(r)=r/2$ and $f_1(r)=(3r+1)/2$ modulo $m$. Both are permutations. An odd transition from $r$ and an even transition from $v$ have a common output precisely when
$$
 v=F(r)=3r+1\pmod m .
$$
This is the relation for unrestricted integer lifts. An observed trajectory can omit edges. One alternating pair advances the scaled coordinate $2r+1$ by multiplication by three. A closed alternating walk of $j$ pairs forces $m\mid (3^j-1)(2r+1)$. For prime $m$, all nonconstant cycles therefore have pair length divisible by the multiplicative order of three. The full permutation has one fixed point and $(m-1)/\operatorname{ord}_m(3)$ other cycles. This concerns common outputs, separate from iterating $T$ in time.

Index columns by $f_0(r)$. Each orbit $U$ of $F$ contributes a square block of the linear combination $sE+tO$, also called a matrix pencil. A determinant term on that block must use either all even or all odd edges. Therefore, up to one overall sign,
$$
 \det(sE+tO)=\prod_U\left(s^{|U|}\prod_{r\in U}e_r
               +(-1)^{|U|-1}t^{|U|}\prod_{r\in U}o_r\right).
$$
A singleton contributes both terms in the same matrix entry. The identity is integral and specializes to any field. Invertible changes at the input and output multiply the determinant by a nonzero scalar. An invertible change at the parity site makes a projective change of the variables. Thus the zero polynomial and projective root multiplicities are intrinsic. Individual numeric residues and individual entries are coordinate dependent.

## 2. Precisely how much freedom do the counts leave?

Fix the vectors $I_r$ of outgoing counts and $J_y$ of incoming counts. For every admissible table,
$$
 I_r=e_r+o_r,\qquad J_{f_0(r)}=e_r+o_{F^{-1}(r)}.
$$
Subtract the equations for two tables. The odd-count difference is constant $d_U$ along each orbit $U$ of $F$, and the even-count difference is its negative. Conversely such changes preserve both margins if $-\min_U o_r\le d_U\le\min_U e_r$ for each $U$, where the minima run over that orbit. Preserving the odd total additionally requires $\sum_U |U|d_U=0$. One can solve the integer constraints orbit by orbit. Realizing a table as one path also requires the Euler trail conditions and the appropriate parity lift.

For a prime with three a primitive root there are two orbits. To change the joint table while keeping all three margins, the fixed class $2r+1=0$ must carry at least $m-1$ visits. Thus differences of the kind exhibited below can be impossible in short windows.

**A limitation of one score.** For any two lawful nonnegative tables sharing $I,J$, the maximum complex matrix rank among contractions $sE+tO$ agrees. Indeed on every changed orbit the table losing even counts has a full even permutation, and the other has a full odd permutation. Both blocks have full generic rank. Unchanged blocks agree and one generic choice of $s,t$ attains the simultaneous maximum. This explains why we also examine root multiplicities, arithmetic reduction and overlaps. The argument does not apply to arbitrary rewired data.

## 3. Comparing two stretches of one genuine positive orbit

Take $m=5$. Starting at $2\,954\,041\,617$ the states at steps 16 and 32 are $295\,737\,722$ and $29\,607\,167$. Each 16-step window goes from residue 2 back to residue 2. Both input and output counts are $(3,4,4,3,2)$, both have eight odd steps and the same squared tensor norm 38. The branch count vectors are

| Window | $e$ | $o$ | $\det(sE+tO)$ | Complex tensor rank |
|---|---|---|---|---|
| First | $(2,2,0,2,2)$ | $(1,2,4,1,0)$ | $-64s^4t$ | 6 |
| Second | $(1,1,4,1,1)$ | $(2,3,0,2,1)$ | $-4s^5+48st^4$ | 5 |

The difference saturates the fixed-class condition in Section 2. The flattening ranks are $(2,5,5)$ for both. The [companion proof](Transition-witnesses.md) justifies the exact tensor ranks. The first has a projective root of multiplicity four and corank one, and adding one odd edge $4\to4$ gives a pencil with five simple roots. The second has five simple roots from the outset.

**Arithmetic separation under all powers.** For a field $K$ and $N\ge1$ write $R_N$ for the largest matrix rank after contracting the entire first site of $\mathcal T^{\otimes N}$ by any linear functional over $K$. This permits joint choices across copies. Over $\mathbb C$ both examples have $R_N=5^N$ by an invertible one-copy contraction. Reduce the integer counts modulo two, keeping states modulo five. The first window has just two surviving entries, odd $0\to3$ and odd $3\to0$. The second has only four active input rows and its even slice matches all four to different columns. For every $N$ over $\mathbb F_2$,
$$
 R_N(\text{first})=2^N,\qquad R_N(\text{second})=4^N.
$$
The active rows give the upper bounds. Tensoring the indicated slices attains them. This is invariant under invertible local maps over the reduction field. Arbitrary complex basis changes need not preserve integral data. The powers here are copies of one tensor, with no assumption of independent times in an orbit.

## 4. A control preserving the ordered parity sequence

The six shortened steps from 45 give $45,68,34,17,26,13,20$. Fix the bit sequence $100101$, the two endpoint residues zero, and both input and output counts **separately for each parity**. There are exactly four compatible residue lists among the $5^5$ choices of interior residues. Only the original is lawful. All have one-step flattening ranks $(2,5,5)$. The two-step column lists the three matrix ranks obtained by separating each single site from the other two in the overlapping length-two tensor.

| Residue list | $R_1$ over $\mathbb C$ | Two-step flattenings |
|---|---|---|
| **0 3 4 2 1 3 0** | **4** | **(3,5,5)** |
| 0 1 4 2 3 3 0 | 5 | (3,5,4) |
| 0 1 4 3 3 2 0 | 5 | (3,4,4) |
| 0 3 4 3 1 2 0 | 4 | (3,4,5) |

For the first rewiring the determinant is $s^2 t^3$ and for the second it is $s^3 t^2$. The actual table and final rewiring share a deficiency. Two input rows only reach the same column. The other three rows can simultaneously reach three other columns. In fact the final rewiring is just a relabelling at the one-step sites. The overlapping observations separate all four here. Boundary effects contribute to those two-step ranks. The experiment illustrates detection on this fixed family, without a general classification claim.

There is an exponential separation between the actual tensor and the first rewiring in this contraction test. For the actual path the bipartite support components are a $2$-by-$1$ star, a $1$-by-$2$ star, and two singleton edges. The two edges at each star have different parities. In a product of $N$ copies, select $a$ stars of the first type, $b$ of the second, and $c$ singleton positions. The block has dimensions $2^a$ by $2^b$, and each of its entries uses a distinct parity word within the block. Generic joint coefficients therefore attain full rectangular rank. Different blocks may share coefficients, but a finite product of nonzero minor polynomials remains nonzero. The total is
$$
 R_N=\sum_{a+b+c=N}\binom{N}{a,b,c}2^{c+\min(a,b)},\qquad
 \lim_N R_N^{1/N}=2+2\sqrt2.
$$
Indeed replacing the minimum by $(a+b)/2$ gives the upper bound. The $a=b$ terms alone have the same exponential rate by taking $a,b$ nearest to $N\sqrt2/(2+2\sqrt2)$ and applying the multinomial estimate. The rewiring instead has $R_N=5^N$. The full tensor rank, flattening rank and contraction rank are distinct measurements.

## 5. Why adjacent swaps matter for every modulus

For words $01$ and $10$ the two outputs are $(3x+2)/4$ and $(3y+1)/4$. A shared output implies $3y=3x+1\bmod m$. A closed alternating walk of $j$ pairs forces $m\mid j$. For the full support with $\gcd(m,6)=1$, every input admits both words by dyadic coding and CRT. The alternating permutation is translation by $3^{-1}$, a single cycle of length $m$. Thus a proper subset of its $2m$ incidences has no alternating cycle. This is a rigid restriction even when three has small multiplicative order.

More generally compare $u01v$ with $u10v$, where $u$ has length $i$ and $h$ ones. The common suffix cancels modulo $m$ since its affine slope is a unit. Pulling back through the prefix gives translation by $2^i 3^{-(h+1)}$, still a unit. Consequently for these two words, **input counts, output counts and the word totals determine the entire two-slice table**. The difference argument in Section 2 leaves just one constant on the single cycle, and the word total fixes it. A complete alternating cycle requires observing all $2m$ incidences. A closed alternating walk concerns the relation between two kinds of edges, not a closed integer orbit.

## 6. From a detector to a cycle question

For clocks $n,s$ with $1\le s\le n$ and $D=2^n-3^s>0$, take modular transition counts at $m=D$ (use the one-element ring for $D=1$). A connected balanced nonnegative integer flow on the two legal slices of mass $n$ and odd mass $s$ exists exactly when some positive integer cycle realizes those clocks, allowing repetitions. An Euler circuit gives a word $w$ with affine numerator $3^s x+C(w)$. Returning to its initial residue forces $D\mid C(w)$. Now $x=C(w)/D$ is a positive integer, and $3^s x+C(w)\equiv0\bmod 2^n$ forces the precise parity itinerary by dyadic coding. Conversely a cycle reduces to such a flow. The modular start used by the Euler circuit can differ from the actual integer modulo $D$. Primitivity requires checking the word. A modular return alone at a generic modulus carries no such guarantee.

The equivalence repackages the difficulty. For a contradiction one still needs an independent restriction on the same feasible flow. A rank change across two genuine finite paths gives no universal direction of change. The matrix and counting arguments here are elementary, independent of the arithmetic tensor preprint. On a matrix contraction at unit distance its spectral score is the logarithm of rank. We do not identify these tests with the full three-site planar functional.

## 7. Reproduction

Run [transition_tensor.py](../experiments/transition_tensor.py) and [transition_check.py](../experiments/transition_check.py) under Python 3 with assertions enabled. The first checks the control family, the arithmetic slices through five powers, 200 independent determinant expansions, 9,309 adjacent-swap cases and 54,242 rooted words with $s>0,D>0$ through length 15. The 14 closed words comprise the two rotations of the trivial cycle and their repetitions. Explicit contraction matrices for the control and original at $N=1,2,3,4$ give ranks $(5,25,125,625)$ and $(4,18,82,378)$ by finite-field minors and the proved upper bounds. The second script checks 65,536 single-step and 43,861 two-step common-output edges for odd moduli through 511.

[Lean verification](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49574067151/job/152647155304) covers the alternating congruences and the exact two-step full-support return criterion. The general word extension and tensor statements above are paper proofs. No priority claim is made.
