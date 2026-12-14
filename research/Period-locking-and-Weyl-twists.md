# Period locking, Weyl-twisted returns, and an explicit sector pairing

**Status:** proved on paper and independently checked by exact finite computation. No Lean compilation or independent novelty review; no proof of Collatz. Follow-up to [A2 weight lattices](SU3-weight-lattice.md).

## 1. Order separation for common binary branches

Use the manuscript's map F on E=Z[omega], with pair coordinates (a,b). Call a step binary-even when both coordinates are even, and binary-odd otherwise. At an even step each coordinate halves. At an odd step each coordinate updates by (3x+delta)/2, with delta in {-1,0,1}. The delta values may differ for different states and coordinates.

**Lemma (strict order separation).** If two lattice states follow the same binary branch at a step, a strict inequality between their corresponding coordinates survives the step. Indeed on the odd branch 2(y'-x')=3(y-x)+delta_y-delta_x >= 3-2=1 when y>x. On the even branch y'-x'=(y-x)/2>0. Thus any strict inequality persists along any common binary itinerary. No ordering assertion is made when the two coordinates are initially equal.

**Theorem (period locking).** If a nonzero integer periodic point of F has minimal period k, then its binary itinerary has minimal period k.

Proof: let r divide k be the minimal binary period. If F^r(z) differs from z, choose a coordinate on which they differ strictly. The two shifted trajectories have the same binary branches at all times. Order separation gives the same strict inequality between successive block states, producing a strictly monotone chain in that coordinate from z through F^k(z)=z. Contradiction. So F^r(z)=z, hence k=r.

Consequently for any binary word v with s>0 and any d>=1, the marked integral colored candidates for v^d are exactly those for v, with the same colored blocks repeated d times. In the usual carry notation A=3^s, B=2^r, let C_i be the colored carry in block i, 0<=i<d. Then the congruence

    sum_i A^(d-1-i) B^i C_i = 0 mod (B^d-A^d) E

holds if and only if all the C_i are equal and (B-A) divides their common value in E. Sufficiency follows from the geometric sum; necessity follows from the affine certificate theorem and period locking (the same point yields the same block corrections). Distinct colored words of fixed binary type have distinct carries: at their first differing correction the difference is nonzero modulo 2, and all later contributions are divisible by a higher power of 2. This gives a genuine restriction on weighted color sums for repeated binary words, not just a count modulo six.

In particular the weighted character projector for v^d has exactly the same zero-residue count as that for v even though the number of colorings is raised to the d-th power. Repeated binary periods can be excluded outright when enumerating primitive colored cycles. No conclusion about primitive scalar words follows automatically.

## 2. Infinite periodic binary itineraries

Let v be an r-step word with s odd branches and A/B=3^s/2^r. Write H for the ordinary positive carry (the sum of the weights h_i; H=0 if s=0). For an integer orbit following v forever, block states z_j=F^(jr)(z) satisfy, using the max norm on integer coordinates,

    ||z_(j+1)||_infty <= (A/B) ||z_j||_infty + H/B.

If z_1 != z_0, strict order separation gives a strictly monotone integer sequence in some coordinate of z_j, and hence its absolute value tends to infinity. Otherwise it is periodic from the start.

**Corollary.** An orbit whose infinite binary itinerary repeats a contractive word (A<B) is already periodic, with period dividing r. Indeed the displayed norm inequality uniformly bounds the block states by max(||z_0||_infty,H/(B-A)), excluding the strictly monotone alternative. If the repeating word is expansive (A>B), the trajectory is either periodic or escapes to infinity in norm. The latter implication uses fixed positive affine slopes and uniformly bounded corrections within each block; growth of the chosen coordinate along blocks then forces its magnitude to infinity also at intermediate times. The same conclusions apply from the beginning of any eventually periodic binary tail.

For a finite prefix v^d with A<B, if the first block does not return, the strict coordinate chain and uniform bound imply d <= 2 floor(max(||z_0||_infty,H/(B-A))). This bound is elementary and crude. It does not exclude aperiodic divergence or primitive cycles, and it is not a proof of the conjecture. In one-dimensional Collatz, parity conjugacy already controls periodic itineraries; the point here is the analogous period rigidity despite having forgotten which of three odd colors occurred.

## 3. No nontrivial Weyl-twisted returns

Set L=(2a-b,2b-a,-a-b). The differences of its entries are 3(a-b), 3b, 3a. The signs of a,b,a-b, including zero, are invariant by the original axis-invariance theorem. So the relative ordering (including ties) of the three eigenvalues is constant.

**Theorem.** For any z in E, any k>=1 and any g in the Weyl group S3, F^k(z)=g z implies F^k(z)=z and g z=z. In fact g permutes the three L values, but only a permutation within the equal-value groups can preserve their relative order. Hence g fixes the triple, and the weight embedding is injective.

For a rotation by omega or omega^2 this requires z=0. For a transposition it requires the scalar axis fixed by that reflection; the itinerary of a nonzero point on that axis uses exactly one correction color. In particular every off-axis primitive cycle has exactly six distinct Weyl-conjugate cycles, even after forgetting its starting time. Indeed if a color permutation preserved the cycle as a set, it would take a point to a time shift, and the theorem would force it to fix the point. Off-axis points have three distinct eigenvalues, so only the identity fixes one. Scalar cycles instead have three copies. This turns the sixfold families observed in the original census into a uniform theorem.

### Arithmetic rotation obstruction

For any nonempty-odd colored word of length k with s odd steps, write A=3^s, B=2^k and carry C=u+v*omega. A twisted return F^k(z)=omega*z has affine equation

    (B*omega-A) z=C.

The affine certificate extends to arbitrary prescribed endpoints: if z and the endpoint are integral, the equality forces the colored itinerary by reduction mod 2 and induction. The preceding theorem therefore implies that C is never divisible by B*omega-A in E. Conjugation gives the analogous assertion for B*omega^2-A.

Let M=A^2+AB+B^2. Multiplying by the conjugate denominator shows divisibility by B*omega-A is equivalent to the pair of integer congruences M|(A+B)u-Bv and M|Bu+Av. The second implies the first because gcd(A,M)=1. The inverse rotation similarly gives M|Au+Bv. Therefore the uniform congruences are

    M does not divide Bu+Av,
    M does not divide Au+Bv.

All prime factors of M are 1 mod 3: M is coprime to 6, and for p|M the residue B/A is a nonidentity cube root of unity modulo p. These exclusions are exact for every colored word with at least one odd step, for either sign of B-A. The scalar denominator B-A is different from M; gcd(B-A,M)=1 (M=3A^2 mod B-A, and gcd(B-A,3A)=1). Thus the rotation obstruction cannot be read as a new obstruction modulo the ordinary cycle denominator. It does not exclude nontrivial scalar cycles.

## 4. Explicit symmetric/alternating pairing

Let X_w be the finite set of integral periodic candidates for a fixed nonempty-odd binary word. The Weyl group acts on functions on X_w. Use the Weyl-antisymmetric polynomial

    Delta(a,b)=a*b*(a-b).

It transforms by the sign of the permutation, and Delta^2=(4N^3-P^2)/27. Multiplication by Delta sends every invariant function to an alternating function. Every alternating function vanishes on the scalar axis states, because their stabilizers contain a transposition. Conversely, on the off-axis states Delta is nonzero, so division by Delta gives an invariant function. Extending it by zero on scalar states shows that the multiplication map is surjective. Its kernel consists exactly of invariant functions supported on scalar states.

Thus there is a completely explicit pairing of all off-axis symmetric and alternating sectors, with a scalar-supported kernel. Its dimension is precisely 1 if (B-A)|H, otherwise 0. This recovers the previous Weyl multiplicity formula but identifies the actual obstruction of the pairing. It is analogous to an index calculation, not a quantum-mechanical model. A universal argument that multiplication by Delta is injective on the full invariant space would be exactly the scalar no-cycle problem (after excluding the trivial cycle). We do not have that argument.

## 5. Independent computation

Run from the repository root:

    python experiments/weyl_twists.py > reproduced_weyl_twists.json

The computation was run in Python 3.13; no external dependencies. It independently enumerates all 349,515 nonzero colored words of lengths 1 through 9. For each it constructs carries by the forward affine recurrence, solves all six twisted affine equations by Cramer's rule, verifies any integral solution by direct iteration (including the full prescribed colored word), checks the two linear congruence exclusions and the period-locking identity for all ordinary returns. It also checks equivariance, antisymmetry and preserved coordinate-order signs on 19,881 lattice points in [-70,70]^2.

Results: 699,030 rotation congruence tests, no divisible cases; 228 ordinary marked returns and 78 monochromatic returns over these lengths, exactly 78 reflection-twisted returns, no rotation-twisted returns. All 228 ordinary returns obey period locking. Meet-in-the-middle counts for selected words and repetitions plus 231 further repeated primitive binary necklace cases all agree with the theorem (length of base <=9, repeats 2 or 3, total odd count <=16 for the additional scan). The results JSON records the exact counts. Finite checks supplement the proofs, not substitute for them.

## 6. Next decision

The most promising addition to the manuscript is period locking and its infinite binary-tail corollary. It proves a restriction that was not built into the colored-carry triangle itself. The twisted-return congruences and explicit pairing are good supporting results. All survive the mirror test, in the sense that they remain true for the reflected geometry, so they cannot on their own imply the absence of nontrivial positive scalar cycles. The next unresolved target is a uniform arithmetic inequality or cancellation theorem for *primitive* positive-denominator words, or an argument excluding aperiodic positive scalar divergence. No novelty claim beyond this repository is made. Relevant established background: classical scalar rational-cycle and parity-conjugacy results, and Steffen Kionke's work on higher-dimensional Collatz mappings (https://arxiv.org/abs/1511.05893).
