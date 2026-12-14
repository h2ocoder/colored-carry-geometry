# Finite parity agreement and complementary return certificates

December 14, 2026. Paper proofs plus exact finite checks. Classical parity conjugacy is the underlying result; no novelty claim and no solution of Collatz.

## 1. Exact first disagreement across denominators

Use positive odd denominators q,r and integer numerators x,y. The map T_q(n) is n/2 for even n and (3n+q)/2 for odd n. Its parity digits are those of the ordinary rational T orbit of n/q. Odd scaling gives T_(qr)(rx)=r*T_q(x) and T_(qr)(qy)=q*T_r(y), including the two parity cases. Thus comparisons on different denominator lattices reduce to a single lattice.

If d=rx-qy is nonzero, the first index at which the two itineraries disagree is exactly v2(d), indexing the initial state by 0. Indeed, whenever the current difference is even the parities agree, and the next difference is either d/2 or 3d/2. Its 2-adic valuation drops by exactly one. At valuation zero the two parities differ. When d=0, the two rational starting points are identical and all digits agree.

Equivalently, the first N digits agree if and only if 2^N divides rx-qy. This is classical finite parity conjugacy in cross-multiplied form (Bernstein and Lagarias, *The 3x+1 conjugacy map*, Canadian Journal of Mathematics 48 (1996), 1154--1169, https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13). The direct valuation argument avoids a 2-adic API. In particular distinct rational numbers with numerator magnitude and positive odd denominator at most H cannot share more than floor(log2(2H^2)) parity digits: the nonzero cross-difference has magnitude at most 2H^2. Hence a prescribed prefix of length floor(log2(2H^2))+1 has at most one rational realization in that bounded-height class. This is a uniqueness bound, not an existence or unbounded rationality theorem.

## 2. A finite certificate for a periodic rational complement candidate

Let X_i=T_q^i(x) be any fixed-odd-denominator numerator trajectory. Let Y_i=T_r^i(y) be a proposed complementary trajectory with a verified repeat Y_a=Y_b, 0<=a<b. Put d=X_b-X_a.

- If d=0, both trajectories repeat from a with shift b-a. Their parity digits are complementary forever if and only if the first b digits are complementary.
- If d is nonzero, the first b+v2(d)+1 digits CANNOT all be complementary.

Proof of the second claim: put v=v2(d). The two X trajectories starting at X_a and X_b must have opposite parity at their relative index v by the exact first-disagreement lemma. But the two Y trajectories starting at Y_a and Y_b are identical. If both corresponding X digits are complementary to their Y digit, the X digits agree, contradiction. This proves the certificate. For the first claim both deterministic repeats imply eventual periodicity of the pair, so the first b comparisons suffice.

One can therefore reject an eventually periodic rational candidate without simulating it to an arbitrarily chosen parity horizon. First certify its repeat, then use the original trajectory's actual cross-time difference to compute the necessary finite test length. The same proof works for negative numerator trajectories. It makes no assertion about discovering an eventually periodic candidate, about certifying a repeat in arbitrary T_r orbits, or about bounding r across all rationals.

The earlier complementary product descent proves at least one orbit must repeat when two fixed odd-denominator rational orbits are truly complementary forever. The parity coding argument now transfers the repeat to the other orbit at the same indices, yielding a direct proof that both repeat. This is precisely the rational-complement obstruction, not a proof of rationality of a scalar parity complement. For a divergent scalar orbit every rational eventually periodic complement candidate must fail a finite test, but there are infinitely many candidate heights.

## 3. Executed finite checks

Run `python experiments/parity_mismatch.py` (Python standard library). The exact run checked 107,584 numerator pairs across positive odd denominators 1 through 15 and numerators -20 through 20; 628 represented equal rational numbers. For unequal pairs, it checked agreement up to the exact valuation and disagreement at the following digit. The largest observed agreement among distinct pairs was 8 digits.

The second part directly constructed the affine periodic rational point for every marked binary word of lengths 1 through 12, checked its first period and tested the certificate against eight positive, negative, and zero scalar seeds. There were 65,520 tests and 36 finite matches with an actual repeated original state; the latter were also checked for three blocks. For the nonrepeat cases every candidate was rejected by the derived length bound, at most 19 digits in the tested range. These are finite checks, not a proof of convergence or a claim of universal numerical constants. Exact output is in parity_mismatch_results.json.

## 4. Lean status and remaining tasks

ParityCoding.lean formalizes the divisibility direction for a fixed denominator, infinite parity injectivity, transfer of a repeated state to a complementary numerator orbit, and the two-orbit periodicity consequence of complementary product descent. The converse valuation identity, cross-denominator version, bounded-height uniqueness, and finite repeat certificate are paper arguments, not yet formalized. CI for the module must be checked before claiming kernel verification. The previous CompanionBound module passed run 49225301875 with 135 audited declarations; its ranking/product bridge and external premises remain unformalized.

The positive-cycle companion-denominator lower bound from the previous run is unchanged. The candidate-certification approach cannot turn a finite rational search into a proof of scalar divergence without a new height bound or a constructive rationality theorem. Next formalize the converse finite-prefix identity and complementary integer-pair classification; separately continue searching for an independent upper bound or arithmetic contradiction for companion denominators of hypothetical positive integral cycles.
