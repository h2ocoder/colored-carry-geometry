# Coherent contraction clusters for single-even-run cycles

December 14, 2026. Paper proof using a published linear-forms-in-logarithms theorem and a small exact executed residual check. Not kernel-verified. This follows Fixed-depth-counterfamily.md: unlike local CRT matching, retain the affine relationship between the endpoints of a whole contracting stretch.

## Result and scope

In the shortened scalar Collatz map T, suppose every cyclic maximal even run has length exactly one. Write complete run pairs as C_a = 1^a 0, a>=1, and A=C_1=10. Every nontrivial positive integer cycle of this type must have at least two cyclically separated nonempty maximal A stretches (and therefore at least two intervening expanding stretches of C_a with a>=2).

In particular NO nontrivial positive integer cycle has cyclic itinerary W A^u, where u>=1 and W is an arbitrary nonempty concatenation of complete C_a runs with a>=2, with no restriction on the individual a, the length of W, or its internal ordering. This includes all B^v A^u with B=110, even without fixing a minimum floor or multiplier interval. The number of ordinary local minima is not bounded a priori: the result is not the classical exclusion of scalar 1-cycles (one ordinary local minimum).

## Normalization and coherent cluster identity

At every local minimum n of a single-even-run cycle, n is odd and n=1 mod 3: it follows a shortened odd step and then one even step, so n=(3m+1)/4 for an odd m. Thus n=6x+1 with integer x>=0; nontrivial positive cycles have x>0 (otherwise they contain 1). By the complete-run formula the next minimum in these coordinates is

    F_a(x) = (3^a*x+c_a)/2^(a+1),   c_a=3^(a-1)-2^(a-1).

The normalized A is homogeneous, F_1(x)=3x/4. For a>=2, write F_a(x)=r_a*x+(r_a-1)*p_a, where

    r_a=3^a/2^(a+1)>1,
    p_a=c_a/(3^a-2^(a+1)) in (0,1].

Indeed c_a>0 and (3^a-2^(a+1))-c_a=2*3^(a-1)-3*2^(a-1)>=0. The composition of two maps of this form with slopes r,t>1 and shifts p,q in (0,1] has slope tr and shift [t(r-1)p+(t-1)q]/(tr-1), a convex combination of p and q. By induction every nonempty expanding stretch W has map R*x+(R-1)*p with R>1 and 0<p<=1. This is a bound on the exact affine carry of an arbitrarily heterogeneous expanding stretch, not an independently assigned minimum.

Every A^u stretch from z to y obeys 4^u*y=3^u*z. Integer endpoints imply 3^u | y; since y>0, y>=3^u. This is the coherent contraction endpoint constraint missing from the matching relaxation.

For a mixed cyclic word with b expanding stretches W_i and preceding A stretches of lengths u_i, let y_i be the normalized valley at the beginning of W_i. Let s be the total odd count and k the total shortened period, N=3^s, D=2^k, Lambda=log(D/N). Multiply the exact ratios across the cycle, including the homogeneous A stretches, to obtain

    D/N = product_i (1+p_i*(1-R_i^(-1))/y_i),
    0<Lambda < sum_i 1/y_i <= sum_i 3^(-u_i).

Each factor is >1. This is an upper bound on the multiplier that remains valid even for very long heterogeneous expanding stretches. It bounds at least one u_i by log_3(b*(2s)^14), using the published lower bound below. It does NOT force every u_i to be short, or exclude mixed cycles with b>=2. All-A cycles return only at x=0, and all-expanding cycles strictly increase.

## Complete one-cluster exclusion

For b=1 write u=u_1, y=y_1, R=R_1, p=p_1, E=D-N. The exact ratio gives

    E*y/N = p*(1-1/R) < 1,
    3^u | y,  y>0,
    E*3^u < N.

Let v count the complete expanding runs, each with at least two odd steps. Then s>=u+2v, k=s+u+v, u>=2k-3s. Since D>N and 3^12>2^19, we have k>19s/12, so u>s/6. Also s>=3 and s+2<=k<2s.

Invoke Rhin's bound in Simons and de Weger, Acta Arithmetica 117 (2005), p. 61, Lemma 12 (their K=s and K+L=k):

    Lambda > exp(-13.3*(0.46057+log s)) > (2s)^(-14).

The second inequality follows from 0.46057<log 2 and 13.3<14. Since Lambda<3^(-u), a hypothetical cycle satisfies

    3^(s/6) < 3^u < (2s)^14.

For s>=600 this is impossible: 3^100>1200^14 by exact integer comparison, and the log ratio (s/6)log 3 - 14 log(2s) is strictly increasing for s>=600 (derivative log(3)/6-14/s>0). Therefore s<600.

For every integer 3<=s<600 and s+2<=k<2s, discard E<=0 and E*3^max(1,2k-3s)>=N. This checks a superset of the admissible pairs, with no parity-frequency approximations. At a surviving pair put u_min=max(1,2k-3s). Necessarily y is a positive multiple of 3^u_min and y<=floor((N-1)/E). The exact executed certificate leaves only:

| s | k | u_min | upper y |
|---:|---:|---:|---:|
| 3 | 5 | 1 | 5 |
| 5 | 8 | 1 | 18 |
| 10 | 16 | 2 | 9 |

This produces 8 pair-associated normalized endpoints, or six distinct original minima n=6y+1: 19,37,55,73,91,109. Each is directly iterated by T to 1, excluding a nontrivial cycle. Thus the infinite class is excluded using the published theorem and a finite exact certificate, rather than extrapolating a sampled pattern.

## Executed checks

    node experiments/single_even_cluster.js

The identical function saved in the script was executed using JavaScript BigInt before writing the source and JSON output. It examined 178503 (s,k) pairs, 74282 with E>0, with exactly the three survivors listed above. Eight endpoint candidates reduced to six distinct seeds; all reached 1 in a total of 304 shortened steps (14,15,71,73,59,72 respectively). Also checked 5001 actual single-even normalized run equations on starting x=0..10000 and the shift inequality on all 1364 expanding words of lengths 1..5 with labels a=2..5. No assertion failed. Those latter checks are illustrative finite checks, not the proof for arbitrary a or arbitrary W. An independent Python enumeration of the same pair inequalities also returned the three pairs and upper y values 5,18,9.

## Prior art, limitations and next step

The ordinary complete-run affine formula and the transcendence-bound-plus-finite-check method are classical: J. Simons and B. de Weger, Theoretical and computational bounds for m-cycles of the 3n+1-problem, DOI https://doi.org/10.4064/aa117-1-3, Lemma 12; actual p.61 was inspected. The normalized a=1,2 restriction is the known two-branch map H of Yolcu, Aaronson and Heule (https://www.cs.cmu.edu/~mheule/publications/collatz.pdf, Prop. 4.15). Related recent non-refereed work on long-run floors for this two-branch map is https://rstation.ai/problems/collatz/papers/300. The argument above permits arbitrary a>=2 in each expanding stretch, but novelty of the precise exclusion is not established; do not claim priority. This is a restricted scalar cycle theorem, not a colored-lattice proof or a solution to Collatz.

The generic bound for b>=2 is insufficient: arbitrarily long contracting stretches can coexist in the inequality with one short stretch, whose term dominates the sum. A useful next target is a coherent valley-to-valley floor propagation bound for heterogeneous expanding stretches that controls the contribution of short A stretches following long ones. Even runs of length >1 also break the common 6x+1 normalization and require a different argument. Scalar divergence was not advanced in this pass.

CI: actual run 49292564989 job 151663512452 logs reread; 8970 build jobs and 329 audited declarations with standard allowed axioms. No push workflow runs on the initial branch head 6384ea3; compare 5affd6e to that head returned no Lean or workflow changes. No new Lean verification and manuscript not compiled. Main unchanged by this work.
