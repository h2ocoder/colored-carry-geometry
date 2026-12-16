# The three-sum obstruction even with prime starts

Fix $H>81/16$, an odd modulus $M$ and a unit $a\bmod M$. There exist six **distinct prime starts**, all congruent to $a\bmod M$, with the properties of the [three-sum construction](Three-sum-barrier.md). The fragments can be arbitrarily long, and their six starts arbitrarily close in relative size. The two triple sums agree at the start and the finish. The sole low row at the minimum is the largest normalized row.

This rules out rescuing that local reset argument simply by imposing primality and a common unit class at the starting cut. The six fragments are not required to be shifts of one orbit. No prime assertion is made about their subsequent states. A constraint on the prime indices, or residues depending on the candidate rather than fixed in advance, would be a different problem.

## An exact instance

The [checker](../experiments/prime_fragments.py) verifies the following two triples with integer arithmetic.

| Left | Right |
|---:|---:|
| 1189610914941677707784179013859721 | 1189629060788667127494676974203041 |
| 1189619947487261195157135073390201 | 1189639046941425075909812821322401 |
| 1189692595938551634839504748273121 | 1189655350637398334376329039997601 |

Every start is prime and congruent to 1 modulo $15015=3\cdot5\cdot7\cdot11\cdot13$. They lie within $0.01\%$ of each other. The common sum is $3568923458367490537780818835523043$ initially and $3969277676543340800527451889212772$ after 68 shortened steps. All 414 visited states are distinct. The overall ratio of maximum to minimum is below $5.191$.

Run `python3 experiments/prime_fragments.py` alongside `three_sum_barrier.py`. The provided [output](../experiments/prime_fragments_results.txt) can be reproduced using the standard library. Primality follows from recursive certificates exhibiting a unit of order $p-1$ modulo each candidate $p$. Its order divides $p-1$ by the verified power, and divides none of $(p-1)/q$ for the verified prime divisors $q$ of $p-1$. A composite integer cannot have this many units. Small primes are tested by trial division.

## Why arbitrary fixed unit classes work

Use the three-sum construction with $W<\min(2(1-2\beta),\log_3 H-1)$ and choose the starting time $l$ sufficiently early with $W<z_l<\log_3 2$. Such times exist by irrational rotation. The levels are zero at $l,l+1$ and the common bit at $l$ is 1, so the prescribed starting progressions are odd. Enlarge $M$ to a multiple of 3 if needed, extending the chosen unit class to remain a unit. Let $T$ be the common number of steps.

As in that construction there are representatives $r_i$ of the six starting classes modulo $P=2^T M$ with the chosen odd-modulus residue and $r_1+r_2+r_3=r_4+r_5+r_6$. Each is coprime to $P$. Consider the six affine-linear forms of five variables
$$
 x_i=r_i+P u_i\quad(1\le i\le5),\qquad
 x_6=x_1+x_2+x_3-x_4-x_5.
$$
The last value retains its required class. No pair of forms has proportional linear parts, and the linear image has rank five and codimension one. For a prime dividing $P$, no output is zero modulo that prime. For any other prime one can choose the five variables so that the first five outputs are all 1 modulo the prime. The sixth is then 1 as well. This proves local admissibility.

Apply the unconditional complexity-at-most-two result of [Green and Tao, *Linear equations in primes*, Corollary 1.7, page 10 of the preprint](https://arxiv.org/pdf/math/0606088#page=10) ([journal version](https://annals.math.princeton.edu/2010/171-3/p08)). The main theorem's more general conditional case is unnecessary. The corollary applies to these fixed forms in dilates of any sufficiently small open box on which the limiting forms are positive. The singular series is positive by admissibility and the pairwise independence of the linear parts. The positive main term gives simultaneous prime outputs for all sufficiently large dilations.

To choose a box, first take the six slopes
$$
 (1,1,1,1,1,1)+\eta(0,1,9,2,3,5)
$$
for small $\eta>0$. The sixth slope is the required linear combination of the first five. At $\eta=0$ the leading values of the six trajectories have strict range below $H$ and a unique minimum at the exposed row as in the three-sum proof. Different times are separated by their distinct phases. For small positive $\eta$ the same strict conditions persist, while the normalized order now separates all rows at every time. At a common time rows on different levels are separated by their levels, and those on the same level by that strict order. This leaves an open box of choices for the first five slopes. Taking $u$ in a large dilation of a closed subbox with positive volume ensures the actual values satisfy all these inequalities, since the affine constant terms remain fixed. Shrinking $\eta$ and the box gives any specified relative closeness. The conclusion is for each fixed finite fragment and fixed modulus, without a uniform size bound for the prime solutions.
