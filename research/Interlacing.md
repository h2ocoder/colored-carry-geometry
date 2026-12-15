# A closed transition tensor can determine the cyclic parity word

Paper proof with a finite integer certificate. This note uses the notation and branching bound of [Resonant-flow.md](Resonant-flow.md). In particular $m$ is coprime to six, $n$ is the length of a single closed labelled walk with $s$ one-steps, $W=n-s+s\log_2 3$ and $L=\log_2 m$. The actual residue coordinates, branch labels, and edge multiplicities are retained throughout. Arbitrary independent basis changes at the tensor sites need not preserve the conclusion.

**Theorem.** Assume $s/n\le631/1000$ and $m\ge3\cdot 2^{127n/128}$. Two distinct residues cannot occur in alternating cyclic order $u,v,u,v$ with different outgoing labels at the two marked occurrences of $u$, and likewise at the two marked occurrences of $v$. Under these hypotheses the nonempty connected balanced transition tensor determines its parity word up to cyclic rotation.

The first assertion only examines four marked occurrences, with arbitrary unmarked visits between them. The second assertion uses the branching theorem. An immediate specialization is the resonant modulus $D=2^n-3^s>1$ for any hypothetical family of positive cycles with $\log_2 D=n-o(n)$, for all sufficiently large $n$. Here $s/n<\log_3 2<631/1000$. At resonance, the determined word in turn determines the positive integer cycle up to rotation. The result supplies no efficient algorithm to find such a tensor and does not exclude cycles.

**A small-modulus failure.** Eight shortened steps from 151 and 291 give the parity words 11100000 and 11000010. Their residue walks modulo 5 are $(1,2,1,2,1,3,4,2,1)$ and $(1,2,1,3,4,2,1,2,1)$. Both are closed modulo five. Even their full labelled one-step transition counts agree, with just two branching residues. The words are not cyclic rotations since only the first has three consecutive ones. This shows why the size condition deserves attention. Neither trajectory is an integer cycle.

## 1. Four nonzero determinants

If four marks alternate, their paths give $P,Q:u\to v$ and $R,S:v\to u$ with disjoint occurrences covering the walk. The first bits of $P,Q$ are distinct, as are those of $R,S$. Write $s_A$ and $e_A$ for odd and even counts in path $A$, $a=e_A+s_A$ for length, and $C_A$ for the carry, so $2^a F_A(x)=3^{s_A}x+C_A$.

Omit $S$ for now. The loops $PR,QR$ fix $u$, so concatenating them in either order and cancelling the common terminal $R$ gives
$$
 m\mid C_{PRQ}-C_{QRP}.
$$
This is also the determinant with rows $(3^{s_P},-2^{|P|},C_P)$, $(3^{s_Q},-2^{|Q|},C_Q)$, $(-2^{|R|},3^{s_R},C_R)$. The difference is odd because the words have different initial bits. The same argument holds for each omitted path. In every case the remaining triple consists of two paths in one direction and a middle path in the other direction.

For a triple $A,B,C$ in path order, the three terms of the positive carry are
$$
 C_{ABC}=3^{s_B+s_C}C_A+2^a3^{s_C}C_B+2^{a+b}C_C.
$$
Here $b=|B|$. The reverse order gives three other terms. Each difference has absolute value at most three times the largest of its six nonnegative terms.

## 2. An exact finite certificate

For each omitted path choose one of the six terms with the largest **upper exponent** defined next. A term is at most $2^F$, where $1000F$ is a linear form in the four pairs $(e_A,s_A)$. Assign its integer coefficient pair to each path as follows.

| Role in the term | Even coefficient | Odd coefficient |
|---|---:|---:|
| Omitted | 0 | 0 |
| Before the carry | 1000 | 1000 |
| The carry itself | 1000 | 1585 |
| After the carry | 0 | 1585 |

These bounds follow from $3^{1000}<2^{1585}$ and $C_A<2^{e_A}3^{s_A}$. The omitted path leaves its same-direction partner in the middle of the triple. Either order on the two opposite-direction paths is possible.

For each of the $6^4=1296$ selections of one row per omission, the [certificate](../experiments/interlace.py) finds weights $w_j\in\{1000,1585\}$ on the four rows for which
$$
 128(369 A+631 B) < 127000000\sum_j w_j.
$$
Here $A$ is the maximum, over the four paths, of the weighted sum of its even coefficients. Similarly $B$ is the maximum of the weighted odd coefficients. In particular $B\ge A$. This check uses only integer arithmetic. For clarity the complete search is to iterate the four choices independently, try the sixteen weight vectors, and assert that some vector satisfies the displayed strict inequality in each case. The powers of two and three used for rounding the logarithms are checked directly.

Indeed, if $F_j$ are the selected exponents, then
$$
 \frac{\sum_j w_j F_j}{\sum_jw_j}
 \le\frac{(n-s)A+sB}{1000\sum_jw_j}
 \le\frac{n(369 A+631 B)}{10^6\sum_jw_j}<127n/128.
$$
Some omission therefore has all six terms at most $2^{F_j}<2^{127n/128}$. Its nonzero determinant is divisible by $m$ but has magnitude below $3\cdot2^{127n/128}$. This proves the exclusion. The word count and the upper bound on $s/n$ are the only path-length inputs.

## 3. Uniqueness of the cyclic itinerary

The hypotheses imply $W/n\le1+0.585\cdot0.631<1.37$, so $2W<3L$. By the [branching theorem](Resonant-flow.md) there are at most two branching residues. With none, the walk follows the same directed cycle repeatedly, with multiplicity specified by the counts.

At any branch, a specified outgoing label forces the entire path to the next branching residue, since all intermediate vertices have only one outgoing label. This includes the possibility that both labels have the same immediate target. A return to the branching set is guaranteed by the given closed walk.

With exactly one branch there are two possible excursions back to it. They start with opposite bits, so their combined weight exceeds $L$ by the first loop test of the branching note. If each occurred at least twice we would have $W>2L$, impossible. Thus the cyclic excursion sequence consists of repetitions of one excursion and one occurrence of the other. Its cyclic order is unique for the prescribed counts.

With two branches $u,v$, project the cyclic list of visited vertices onto these two residues, retaining the outgoing labels. Suppose there were two or more runs of $u$. One can pick occurrences with opposite labels in distinct runs. Indeed if no such pair existed, every occurrence in one run would have to match every occurrence in each other run, so the labels would be constant. Both open arcs between the two chosen occurrences contain visits to $v$. Since both labels occur at $v$, one can choose occurrences with opposite labels on these two arcs by the same reasoning. This is the excluded alternating pattern.

Consequently the cyclic projection consists of a single run of $u$ and a single run of $v$. Each has at least two visits. From $u$ exactly one label leads next to $v$, and the other leads back to $u$, because both destinations occur and each label determines its next branch. The crossing excursion occurs once at the end of its run. All preceding excursions are identical. The same holds at $v$. Their counts and paths are fixed by the tensor, which determines the whole cyclic word.

Run the certificate with Python 3 and assertions enabled. All 1,296 choices passed. This finite check does not independently formalize the symbolic proof.
