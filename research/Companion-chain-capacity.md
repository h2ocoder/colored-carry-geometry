# Full odd-successor collision chains and exact image capacity

December 2026. Paper proofs with exact finite experiments and a fixed arithmetic certificate. Not a proof of the positive Collatz conjecture. The full chain count is exact for the specified candidate set; the resulting inequalities are necessary conditions on cycles, not sufficient conditions. No new Lean verification.

## 1. Complete collision classes

Let r>0 be coprime to six, d|r, G=<2,3> in the units modulo d, g=|G|, and C a coset of G. For d=1 use the single residue class and g=1. The candidate set at positive integer threshold L is

    A_L = {a: 1<=a<=L, gcd(a,6)=1, a mod d in C}.

We deliberately allow candidates not coprime to r at primes outside d; actual reduced numerator cycles are contained in this set. Let N=|A_L|. Define the accelerated odd successor

    U(a) = (3a+r)/2^v2(3a+r),    f(a)=4a+r.

For a<b in A_L, U(a)=U(b) if and only if b=f^j(a) for an integer j>=1. Indeed equality of odd successors implies 3b+r=2^e(3a+r) with e>0. Modulo three both left and right unscaled affine numerators equal r, a unit, so 2^e=1 mod 3 and e=2j. Solving gives b=4^j a+(4^j-1)r/3=f^j(a). The converse follows directly.

Every intermediate f-iterate is positive, odd and in C modulo d because d|r and 4 belongs to G. Its residue modulo three advances by r at each application. Thus precisely one of each three consecutive f-iterates is excluded for being divisible by three. Adjacent *admissible* members of a collision class, ordered increasingly, are exactly the two kinds of edges

    a -> 4a+r          if a=r mod 3 and 4a+r<=L;
    a -> 16a+5r        if a=2r mod 3 and 16a+5r<=L.

The intervening f(a) in the second case is excluded. There are no other gaps: intermediate states cannot be excluded for exceeding L if both endpoints are <=L. The edges form finite disjoint increasing paths, one per distinct successor, including isolated vertices. Unlike the previous disjoint-pair construction, an admissible vertex can be the end of one edge and start of the next.

Write E1,E2 for the numbers of these edges. Each is exactly the count of g residue classes modulo 6d in the interval (0,max(0,(L-r)/4)] or (0,max(0,(L-5r)/16)], respectively. Counting vertices minus edges in the paths gives the exact identity

    |U(A_L)| = N-E1-E2.                                     (1)

For instance r=1, a=1 gives the full f-chain 1,5,21,85,341,1365,...; after excluding multiples of three its admissible chain begins 1,5,85,341,..., all with odd successor 1. This example illustrates classes of candidate predecessors, not distinct members of a primitive cycle.

## 2. Exact internal image and cycle flow

Let B_v count candidates a in A_L with v2(3a+r)=v and U(a)>L, and B=sum_(v>=1) B_v. Each B_v has an exact CRT description: 3a+r=2^v mod 2^(v+1), and a in the interval

    (max(0,(2^v L-r)/3), L].

It is the count of 2g residue classes modulo 3*2^(v+1)*d in that interval. Only v satisfying 2^v L<3L+r can contribute. The candidate count N and these edge/exit counts can all be evaluated using ordinary floor arithmetic without enumerating candidates up to L or following an arbitrary trajectory.

Any collision class with two or more members in A_L has a lower member a with 4a+r<=L, hence L>r and U(a)<=(3a+r)/2<=(3L+r)/8<L. Such a class cannot be an exit. Consequently every exiting candidate is a singleton collision class; subtracting B from (1) gives the second exact identity

    |U(A_L) intersect [1,L]| = N-E1-E2-B.                  (2)

Consider a positive rational cycle with reduced denominator r, primitive shortened period k and t odd states, and choose its invariant numerator coset C. Its t odd numerators form a set S on which U is a permutation. Put m=|S intersect [1,L]|. The m distinct successors of selected low states must all be in U(A_L); at most t-m can be above L. Therefore

    m <= N-E1-E2,
    2m <= t+N-E1-E2-B.                                      (3)

These use all coincident-successor chains and all exit valuation classes. They are exact candidate-image capacity inequalities, not a claim that every candidate image can be jointly realized by one cycle.

## 3. Uniform continuous capacity envelopes

For product bounds it is useful to have a simple piecewise-linear majorant independent of the threshold residue. Put c=g/d, rho=c*r, x=L/r. CRT gives

    N <= c L/3+2g,
    E1 >= c max(L-r,0)/24-g,
    E2 >= c max(L-5r,0)/96-g,
    B_v >= [c/(3*2^v)] min(L,max(0,(r+(3-2^v)L)/3))-2g.

The last bound counts the length of the clipped interval, allowing one unit of endpoint error per residue class. It holds even when the interval is empty. Keep only v=1,2 (all other B_v are nonnegative). Define continuous increasing functions G_*, F_* on x>=0 by

    G_*(x) = x/3                  for 0<=x<=1,
             (7x+1)/24            for 1<=x<=5,
             (27x+9)/96           for x>=5;

    F_*(x) = x/12                 for 0<=x<=1/4,
             (7x-1)/36            for 1/4<=x<=1/2,
             (11x-3)/36           for 1/2<=x<=1,
             (17x-1)/72           for 1<=x<=5,
             (65x+11)/288         for x>=5.

Substitution into the preceding count bounds shows

    N-E1-E2 <= rho G_*(x)+4g,
    N-E1-E2-B <= rho F_*(x)+8g.                              (4)

All branches agree at their endpoints; the functions vanish at zero and are strictly increasing and unbounded. In particular both have explicit piecewise-linear inverses. At ascending odd numerator rank A_i, m=i, x_i=A_i/r, (3)-(4) give

    i <= rho G_*(x_i)+4g,
    2i <= t+rho F_*(x_i)+8g.                                (5)

For thresholds L<r the second valuation class B_2 can force additional exits that were missed by the previous v=1-only bounds. For L>5r the E2 chain edges yield an additional capacity deficit that disjoint pairs alone do not capture. Neither correction presumes a random or equidistributed orbit.

## 4. A fixed exact block-product certificate

Theorem. For fixed d and g, if 10000t<=3693k and the primitive shortened period k is sufficiently large (explicit thresholds below), then

    rho/k = r*g/(k*d) > 1223/1000.

Suppose instead rho<=(1223/1000)k. Set M=100000, T=36930, R=122300, U=13589, h=4g, n=ceil(k/M). Then rho<=Rn<=9Un, t<=Tn and k>=Mn-M+1. The multiplier identity is

    2^k=product_i (3+rho/(c*A_i))=product_i(3+1/x_i).

The first at most h factors are <=r+3. The elementary candidate bound N<=c L/3+2g gives c*A_(h+l)>=3l for l>=1, so the first n factors after the initial h have product at most

    3^n binom((U+1)n,n)
    <= [3 (U+1)^(U+1)/U^U]^n.

The inequality follows from the nth binomial term in (1+1/U)^((U+1)n), as in the previous certificate. For subsequent block j>=1, each rank i>=h+jn+1 satisfies by (5)

    G_*(x_i) >= j/R,
    F_*(x_i) >= max(0,2j-T)/R,

using rho<=Rn and nonnegativity of the functions. Put

    x_j^* = max(G_*^(-1)(j/R), F_*^(-1)(max(0,2j-T)/R)).
    Q = [3 (U+1)^(U+1)/U^U] product_(j=1)^(T-1)(3+1/x_j^*).

There are at most T blocks after the initial h; pad any partial or empty blocks with upper bounds >=1. We obtain 2^k <= (r+3)^h Q^n. All x_j^* and factors are exact rationals, since the inverse functions are piecewise rational-linear. The executed BigInt certificate compares the numerator and denominator products and verifies

    Q < 2^99990.

The v=2 exit term improves 7,372 of the 36,929 subsequent block ratios. For comparison, keeping G_* but using the v=1-only internal envelope x/6 for x<=1/2, (5x-1)/18 for 1/2<=x<=1, (17x-1)/72 for 1<=x<=5 gives a product exceeding 2^99990. The evaluated lower block ratios are all <=5, so the certificate does NOT use the new E2 branches; those exact chain corrections remain useful at larger thresholds but are not responsible for this numerical improvement.

Choose K=ceil(Rd/g) and n0>=2h with 10n0-M+1>=0 and (K*n0+3)^h<=2^(10n0-M+1). For n>=n0 the latter inequality persists by induction: (1+1/n)^h<=2 by bounding the binomial expansion by a geometric series with ratio h/n<=1/2, whereas the power of two grows by 1024. Thus r<=Kn and

    2^k <= (r+3)^h Q^n < 2^(10n-M+1) 2^(99990n)
         = 2^(Mn-M+1) <= 2^k,

a contradiction whenever k>=M(n0-1)+1. The executed certificate finds n0=11000 for d=1,5,7,23,47,73, and n0=22000 for d=1081. In particular the universal d=1 theorem holds for k>=1099900001. This is a necessary bound valid for every period above the threshold, not a finite enumeration of long cycles.

## 5. Conditional numerical implications

The same small-seed computation 1..1000 and comparison 3001^6307<2^10000*1000^6307 were re-executed. They imply the required 10000t<3693k for the complement of any hypothetical nontrivial positive integer cycle. As in Companion-period-bound.md, import the previous external period premise 53k>11550000000000 (Hercher's Corollary 29 and Barina's verification; external computations not independently reproduced). This exceeds each of the above period thresholds.

| d | g | Excluded r <= |
|---:|---:|---:|
| 1 | 1 | 266521698113 |
| 5 | 4 | 333152122641 |
| 7 | 6 | 310941981132 |
| 23 | 11 | 557272641509 |
| 47 | 23 | 544631296144 |
| 73 | 36 | 540446776729 |
| 1081 | 253 | 1138774528301 |

The d=1 row is independent of prescribed divisors; other rows require d|r. All follow by exact comparison with floor(1223*d*11550000000000/(1000*g*53)). This modestly strengthens the previous general bound 264778301886, without contradicting any upper bound on r. It remains a lower bound on a hypothetical companion denominator, not an exclusion of the original scalar cycle.

## 6. Reproducibility

Run from repository root:

    node experiments/companion_chain_capacity.js

The executed JavaScript function and its actual returned JSON were stored as Git blobs. All numerator, modular count and product comparisons use exact BigInt arithmetic; small array indices are ordinary exact integers. The direct checks compare exact CRT counts with brute enumeration across 2,914 threshold/coset cases, including 51,031 first-type edges and 2,215 second-type edges, 477,382 total distinct successor-image counts and 366,971 internal-image counts (both totals summed across thresholds, not unique states across all cases). Both exact identities (1)-(2) passed. In 815 of these thresholds there were second-type edges or exits with v>=3.

Targeted deterministic sampling generated 1,050 marked periodic words of lengths up to 120 with required frequency and the raw return congruence for d=1,5,7,23,47,73,1081. Of these, 54 cancelled the required denominator divisor, one had smaller primitive period, and 995 qualifying primitive marked cycles were directly checked. At their 14,672 sorted odd-rank thresholds the exact flow inequalities (3) and both envelopes (4) passed. Of those thresholds, 124 had second-type chain edges and 7,105 had exits with v>=3. No assertions failed. Neither these samples nor the short small-seed checks are an empirical test of the long-period theorem: the latter follows from the proved inequalities and fixed rational certificate.

## 7. Status and next steps

Actual latest Lean CI remains run 49272521997 at a34f9bcd; job 151594180120 logs show 8,968 build jobs and 282 audited declarations, standard axiom allowlist. Git comparison from the built commit to dfc59bc contains no Lean changes. No new Lean code or verification was added. Local inspection found pdflatex, but no Lean/lake; git ls-remote again failed to resolve github.com, so the manuscript remains uncompiled.

Prior art: Lagarias, The set of rational cycles for the 3x+1 problem (Acta Arith. 56 (1990), 33-53, DOI 10.4064/aa-56-1-33-53); Bell and Lagarias, 3x+k forward and backward orbits (see https://www.impan.pl/shop/publication/transaction/download/product/82190). The generalized inverse-branch arithmetic is classical. The particular threshold count, capacity envelopes and fixed numerical certificate have not received independent novelty or mathematical review.

A promising next question is whether the entire induced directed graph on A_L, rather than its one-step image, yields stronger multi-step capacity bounds. In a primitive cycle with at least one high state, the selected low states form directed paths between high states; shared downstream successors and forced long paths might give a stricter bound on their possible number. This is a proposal, not a proved new restriction. The full original-integrality constraint on the companion remains unestablished; the scalar divergence problem was not advanced in this iteration. Formalize the exact finite-set capacity bridge in Lean before making any kernel-verification claim. Main is untouched.
