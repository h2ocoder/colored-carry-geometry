# Sparse unsigned-gap observations: an exact joint CRT cost

15 December 2026. Paper proof and independent exact finite censuses. This extends [the dyadic gap decoder](Gap-decoder.md) and complements [prime trace observations](Prime-cuts.md). It does not assume independence of observations or give a forced return.

## Statement

Use the positive shortened numerator map \(2x_{t+1}=3^{b_t}x_t+qb_t\), \(b_t=x_t\bmod2\), with a fixed positive odd \(q\). Write \(d_t=|x_{t+1}-x_t|\). Observe every \(d_t\bmod2^k\) for \(0\le t<L\), where \(k\ge3,L\ge2\). In addition observe \(d_t\bmod m_t\) for chosen moduli coprime to six; set \(m_t=1\) when no odd observation is made. Put
\[
 N=2^{k+L},\quad R=N/4,\quad M=\operatorname{lcm}_{t<L}m_t,\quad g_{ij}=\gcd(m_i,m_j).
\]
The two simultaneous overlap costs are
\[
 K_0=\operatorname{lcm}_{i<j}\frac{g_{ij}}{\gcd(g_{ij},3^{j-i}-1)},\qquad
 K_1=\operatorname{lcm}_{i<j,\ j-i\ {\rm odd}}g_{ij}.
\]
An empty lcm is one. Both divide \(M\). Every realized combined record has one or two positive input classes modulo \(NM\). Exactly
\[
 \boxed{4M/K_0+4M/K_1}
\]
records have two classes, and all other realized records have one. Thus the number of realized records is \(NM-4M/K_0-4M/K_1\). This counts records, not inputs; the number of ambiguous input classes is twice the boxed number.

The formula explicitly accounts for prime powers shared by two observation times. Disjoint prime observations expand the CRT modulus without resolving the orientation ambiguity; repeated powers may eliminate it, but only according to the time separation. There is no multiplication of overlapping marginal gains.

## Proof

The dyadic decoder identifies at most one class modulo \(N\) for each starting parity. It fixes the complete parity word from the starting parity and the low gap bits via \(b_{t+1}=b_t\mathbin{\mathrm{xor}}(d_t\bmod2)\). For a fixed word, write
\[
 2^t x_t=3^{S_t}x_0+qC_t,\qquad S_t=\sum_{j<t}b_j.
\]
Since \(2d_t=x_t+qb_t\), the odd observation at \(t\) determines \(x_0\bmod m_t\) uniquely: \(3^{S_t}\) is a unit modulo \(m_t\). The generalized CRT therefore either rejects the candidate or determines one class modulo \(M\). Combine with the dyadic class modulo \(N\). This is a decoder with at most two candidate paths, not a search through \(NM\) starts.

For a dyadic record with only one phase, no additional ambiguity is possible. By the eight-pair classification in Gap-decoder.md, the other records have four pairs of each type \(c=0,q\). Their even and odd starts have respective classes \(2c+jR\) and \(2c-q+(-1)^{L-1}jR\bmod N\), \(j=0,1,2,3\). The gap parity is constant \(c\bmod2\) throughout these exceptional records, including the last gap. Thus the even-start word is all even when \(c=0\), or alternating when \(c=q\); the odd-start word is its complement.

Write \(u=d_0^{\rm even}-c\), \(v=d_0^{\rm odd}-c\). Along the exceptional record the exact recurrence is \(d_{t+1}-c=3^{b_t}(d_t-c)/2\) for \(t<L-1\). For a fixed dyadic pair the independent CRT lifts of each starting class range bijectively over \(u,v\bmod M\). At each sampled position equality of the odd observations is precisely
\[
 v\equiv 3^{2S_t-t}u\pmod{m_t},
\]
where \(S_t\) is the even-start prefix count. Negative powers are units in these rings. These congruences on \(v\) are jointly consistent exactly when every pair agrees modulo \(g_{ij}\), by the generalized CRT. For \(c=0\), \(S_t=0\), so this condition is \(g_{ij}\mid(3^{j-i}-1)u\). For \(c=q\), \(S_t=\lfloor t/2\rfloor\): the exponent is zero at even times and minus one at odd times. The difference of the two possible units is a unit modulo any \(g_{ij}\) (it is \(2/3\)). Thus only opposite-parity sample times impose a restriction, namely \(g_{ij}\mid u\).

Equivalently \(K_0\mid u\) or \(K_1\mid u\), respectively. There are \(M/K_c\) choices for \(u\bmod M\) and precisely one compatible \(v\bmod M\) for each. All such pairs produce distinct records, since the same-parity reconstruction already proved injectivity on the classes modulo \(NM\). Multiply by the four dyadic pairs of each type. Positive representatives exist for every class and replay exactly the specified modular data. This proves the formula.

## Two samples suffice, with the right timing

For a common odd modulus \(M\) sampled at time 0 and a set of other times \(J\), the count simplifies to \(4g_0+4g_1\), with
\[
 g_0=\gcd(M,\{3^t-1:t\in J\}),\qquad
 g_1=\begin{cases}M&\text{all sampled times even},\\1&\text{some sampled time odd}.\end{cases}
\]
For \(J\) empty take \(g_0=M\). This follows from the anchor-at-zero CRT condition, or from the pairwise formula. In particular observing two **adjacent** gaps modulo \(M\), at any pair of consecutive times, achieves \(K_0=K_1=M\), the minimum possible eight ambiguous records in this unsigned-gap observation family. These same eight pairs agree on the full odd-modulus gap trace: both \(u,v\) vanish modulo \(M\). Thus two adjacent samples have exactly the same input fibers as observing all \(L\) gaps modulo \(M\). One sample leaves \(8M\) ambiguous records. This is not a claim about independent bits or probabilistic compression.

When \(K_0=K_1=M\), the joint pairs explicitly have the form
\[
 (2c+jRM,\quad 2c-q+(-1)^{L-1}jRM)\pmod{NM},
 \qquad c\in\{0,q\},\quad j=0,1,2,3.
\]
Indeed the dyadic pair formula lifts by CRT and \(M\) is odd. For integer starts \(q=1\), the sharp first collision besides the pair 1,2 is at \(B-1,B\), where \(B=M2^{k+2\lfloor L/2\rfloor-1}\). As in the dyadic proof, take positive representatives; the odd record length has threshold \(RM\) and the even length \(2RM\). For arbitrary sample schedules, distinct same-parity collisions require a difference divisible by \(NM\). Opposite-phase collisions require the respective offsets from \(2c,2c-q\) to be divisible by \(RK_c\). Therefore the simpler sufficient bound \(H<R\min(K_0,K_1)\) guarantees unique identification on \([1,H]\) except 1,2 for ordinary integers.

Examples: with \(M=65\), sampling at times 0 and 1 leaves eight pairs, at 0 and 2 leaves 264 pairs, and at 0 and 3 leaves 56 pairs (13 divides \(3^3-1\)). The equal odd-frequency alternating paths explain the entire loss at the even lag. Using only moduli 5 and 7 at two distinct times leaves 280 pairs, because they have no shared prime factor. With \(k=3,L=20,M=65\) and adjacent samples the sharp threshold is 272,629,760, instead of 4,194,304 for the dyadic-only record. In this example the ambient representative interval grows from 8,388,608 to 545,259,520, still with eight pairs, not a claim that this many starts were enumerated.

## Finite tests, verification and scope

Run:
    node experiments/sparse_gap_crt.js
    node experiments/sparse_gap_variable_moduli.js

The first script was executed as exact JS (small values are integers safely within the 53-bit exact range, large witnesses use BigInt). It enumerated 1,488,000 positive representatives over 200 grids, with 1,080 observation schedules and 10,320,000 record insertions across those schedules. All 80,832 observed paired-record occurrences passed the predicted counts and offset divisibilities. A further 77,632 exact BigInt step comparisons tested the full mixed pair formula at lengths up to 1,000 and modulus up to 1,000,000,007. The second executed script enumerated 943,488 representatives over 144 varying-modulus grids, including shared powers, disjoint moduli, omitted initial times and nonconsecutive times. All 11,424 paired-record occurrences passed the count/offset tests; 12 grids had both overlap costs one. These counts include re-used representatives across grids and schedules; they are not independent statistical observations. No failed assertions.

Classical dyadic finite coding: Bernstein and Lagarias, *The 3x+1 Conjugacy Map*, Canadian J. Math. 48 (1996), 1154–1169, https://doi.org/10.4153/CJM-1996-060-x (publisher abstract rechecked). CRT and affine recovery are elementary. Novelty of the sparse unsigned-gap specialization is not established.

Re-read actual CI job 152718426014, run 49593876528: 1,078 build jobs, 1,257 declarations audited under propext, Classical.choice, Quot.sound; lint skipped. Starting head c657da9 has no push run returned. The new CRT classification is a paper proof, not Lean verified. No Lean or manuscript changes in this pass, preserving the critical dimension and complementary product results.

For a hypothetical nonrepeating trajectory, a repeated mixed record at two sufficiently small starts would force equality, but nothing here forces those starts or a sufficiently long repeat. For every finite parity word, arbitrary prescribed initial residues coprime to two can be lifted by CRT; more observations are not free restrictions on an unknown fixed seed. Next seek an independently forced arithmetic constraint involving repeated prime-power observations on the same path, paying the exact overlap costs above, or a coherent height bound enabling the recurrence criterion. Both scalar problems remain open.
