# Counterfamily to bounded-depth multirun CRT/matching sieves

December 14, 2026. Paper proof and executed exact finite checks. This is a limitation theorem for the previous Multirun-matching-sieve.md, not a counterexample to Collatz.

## Theorem

Fix any lower floor ell>=1 and window depth h>=1. There exist positive nonintegral rational cycles of arbitrarily large primitive shortened period k, whose real minimum exceeds ell, whose complementary odd count t obeys 10000t<3693k, and whose binary words pass the depth-h CRT/matching multiplier test with q=1 and floor ell. In fact they pass even the stronger relaxation that requires distinct minima across ALL odd-run lengths, not just within each same-a group.

More strongly, for any fixed 0<epsilon<1, the same family passes for all integer depths 1<=h<=(1-epsilon) log_12(log k) once k is large enough (natural logarithm inside). Thus no uniformly bounded-depth version of this relaxation can exclude every nonintegral word, even with an arbitrarily high fixed minimum and only two allowed run signatures. This does not rule out filters enforcing actual successor equalities, positivity of backward reconstructed states, or additional global constraints.

## Proof: a two-block rational family

Let A be the complete run 10, with affine map A(x)=(3x+1)/4; let B be 110, with B(x)=(9x+5)/8. Their fixed points are 1 and -5 respectively. Consider the cyclic word B^v A^u, u,v positive, with

    k=3v+2u, s=2v+u, t=u+v,
    a=(3/4)^u, lambda=a*(9/8)^v=3^s/2^k.

Choose an integer M>=max(5,ell). There are arbitrarily large v with u=ceil(v*log(9/8)/log(4/3)) and

    1/(2M)<1-lambda<1/M.

Indeed the ratio of logarithms is irrational: a rational ratio p/q would equate (9/8)^q and (4/3)^p, contrary to unique prime factorization. Density of irrational rotations (including every tail) places lambda in any fixed open subinterval of (3/4,1). Both u and v tend to infinity proportionally to k. Bounded log lambda implies s/k -> log_3 2 and hence 10000t<3693k eventually (use 3^6307<2^10000).

The unique affine return at the start of B^v is

    y = (1+5lambda-6a)/(1-lambda)
      = 1+6(lambda-a)/(1-lambda).

The ordinary periodic-point formula supplies an odd-denominator rational and the prescribed parity itinerary. For sufficiently large u, a<1/4 and lambda>4/5; the inequalities give M<y<12M+1. Each B block increases its minimum and each A block decreases toward 1, so y is the global real minimum (within a complete run, odd steps increase and even steps decrease). If the orbit were integral then, writing z for the peak at the start of A^u, 4^u(y-1)=3^u(z-1) implies 3^u | y-1. But 0<y-1<12M<3^u eventually. This proves nonintegrality independently of the Collatz conjecture. The run word has one cyclic transition A->B and one B->A, so it cannot be a nontrivial power; any period of the binary word also preserves complete-run boundaries and induces a period of the run word. Hence k is primitive.

## Proof: admissible distinct choices with excessive multiplier

A minimum deep within the A block, with h past and h future A runs, has the two-sided window modulus J=6*12^h. One of its two CRT residue classes is 1 modulo J: the fixed point 1 itself follows all the A runs and is a three-unit. Thus every integer 1+Jj is admissible locally (q=1), irrespective of whether these choices constitute a single trajectory.

There are n=u-2h+1 such positions when u>=2h. Choose distinct minima for them as

    m_j=1+J(j0+j), j=0,...,n-1,
    j0=ceil((ell-1)/J).

For every other position its admissible set is infinite, so extend these choices to a globally distinct assignment by avoiding the finitely many values already used. This extension requires no assumption on intersection patterns. Its other factors are >1. Consequently the exact optimum in the all-distinct relaxation is at least

    P=product_j (1+1/(3m_j)).

For x>=1, log(1+1/(3x))>=1/(4x), by log(1+t)>=t/(1+t). Since m_j<=J(j0+j+1),

    log P >= (1/(4J))*sum_(j=0)^(n-1) 1/(j0+j+1)
          >= (1/(4J))*log((j0+n+1)/(j0+1)).

For fixed ell and h, the lower bound diverges as k grows. It also diverges uniformly over 1<=h<=(1-epsilon) log_12(log k), since n is proportional to k, j0 is bounded in ell, and J<=6(log k)^(1-epsilon). Meanwhile the required multiplier 2^k/3^s=1/lambda stays bounded by M/(M-1). Thus the admissible assignment has strictly larger product than the necessary target for all sufficiently large k. The same-a matching relaxation is weaker than the globally distinct relaxation, so it also passes, as do all earlier weaker tests.

This does not show that an exact multiplier equality can be achieved, nor that the assigned values respect the affine successors. It shows why upper-product sieves based only on bounded-depth local CRT membership and distinctness cannot suffice. The coherent long A chain, which forces 3^u divisibility of y-1, detects the nonintegrality that the relaxation misses. The result permits arbitrarily long primitive words of bounded *individual* run lengths 1 or 2; it is not the previous long-single-odd-run counterfamily.

## Exact checks

    node experiments/fixed_depth_counterfamily.js

An initial all-example direct assignment/gcd experiment exceeded the tool execution deadline and returned no result. The revised experiment uses four explicit exponent pairs selected by a floating-point rotation search, then checks all claimed inequalities by BigInt. No floating-point approximations are used in the certificate. With D=2^k, N=3^s and E=D-N, the raw numerator is H=D+5N-6*3^u*2^(3v). Verify M<H/E<12M+1, H/E<3^u+1, H mod E !=0, the frequency restriction, and

    N*(3*m_max+n)>D*3*m_max.

This last inequality is sufficient for P>=1+n/(3*m_max)>D/N, by expanding a product of nonnegative factors. It avoids constructing a huge rational product. Explicitly checked 900 homogeneous CRT memberships (depths 1..9), 9,305 distinct admissible assignment choices on the two smaller examples, and all 1,539 individual parity steps of the first rational cycle. For the larger two, full assignments and individual orbit steps were not enumerated: the exact inequalities and paper construction certify them. The raw denominator bit lengths are not reduced-denominator bit lengths.

| depth | floor M | u | v | k | floor(real minimum) |
|---:|---:|---:|---:|---:|---:|
|1|1000|165|403|1539|6129|
|2|10000|2538|6199|23673|97008|
|3|100000|26962|65854|251486|818614|
|4|1000000|259016|632640|2415952|11626552|

All revised experiment assertions passed. The infinite and variable-depth claims follow from the paper proof, not from these four examples. Saved exact source/output blobs c87e1cf3de445c5ca4fd486c8cdd760c807cda02 and 79f4446bafe14a3a6287da9e3a858d8f99721117.

## Prior art and status

The local-minimum equations are classical (Simons and de Weger, Acta Arith. 117 (2005), 51-70, https://doi.org/10.4064/aa117-1-3), as is the rational periodic point formula (Lagarias, Acta Arith. 56 (1990), 33-53). Preliminary literature search included the indexed local-minimum section of Simons-de Weger and the rational-cycle lemma in the Hungerbuehler rational cycles paper. No novelty claim for the specific relaxation counterfamily has been established.

Latest CI run 49292564989, job 151663512452, reread actual logs: 8970 build jobs, 329 audited declarations, standard axioms only. Compared 5affd6e through e0488ae: no Lean source changes. Critical-dimension and complementary-product sections already integrated; preserved. No new Lean verification. Manuscript revised but not compiled. Neither scalar problem resolved. No new group-order bound or scalar divergence result. Next investigate coherent-chain inequalities that use actual successor constraints (e.g. long repeated complete-run affine blocks and divisibility of both endpoints), rather than optimizing the fixed-depth distinctness relaxation alone. Main untouched.
