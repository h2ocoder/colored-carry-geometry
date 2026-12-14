# Uniform finite-depth successor capacity by inverse residue intervals

December 14, 2026. Paper proof and executed exact finite arithmetic certificate. This builds on the abstract successor-region theorem now kernel-verified in SuccessorCapacity.lean. The new number-theoretic counting and product estimate are not kernel-verified. No proof of either open scalar problem.

## 1. Exact finite-depth inverse path regions

Let r>0 be coprime to six, d|r, C an invariant numerator coset of <2,3> modulo d with size g. For d=1 use the single residue class and g=1. Write c=g/d and rho=cr. For any positive rational X, define the finite candidate region A(X) of positive odd integers a with a/r<=X, a not divisible by three, and a mod d in C. As before this relaxes coprimality to r outside d. Let U(a)=(3a+r)/2^v2(3a+r), and define P_0=A(X), P_(n+1)=A(X) intersect U(P_n). Thus P_n is the set of distinct possible endpoints of n accelerated steps with all n+1 states in A(X).

Fix a depth n>=1 and a valuation cutoff V>=1. Let P_n^(V) restrict every step in the path to valuations 1..V. Read a word (v_1,...,v_n) of these exponents in reverse order from an endpoint y toward its earliest predecessor. Put x=y/r. Start with A_0=1, B_0=0; the j-th predecessor normalized by r is

    x_j=(A_j*x-B_j)/3^j,
    A_j=2^v_j A_(j-1),
    B_j=2^v_j B_(j-1)+3^(j-1).

Positivity and the upper bound X on all predecessors are precisely the half-open interval condition

    x in I_w = (max(0,B_1/A_1,...,B_n/A_n),
                min(X,(B_1+3X)/A_1,...,(B_n+3^n X)/A_n)].

Discard empty intervals. Let q=3^(n+1), and put z=y*r^(-1) mod q, which is defined because r is a three-unit. The earliest predecessor is integral and a three-unit if and only if

    A_n z-B_n = 3^n u mod q, for u=1 or 2.

This gives exactly two residue classes for each nonempty interval. All earlier reverse prefixes are also integral: A_n/A_j is a power of two and B_n-(A_n/A_j)B_j is divisible by 3^j. Hence divisibility of A_n y-rB_n by 3^n implies divisibility of A_j y-rB_j by 3^j for every j. If y is odd, each predecessor is odd, as the affine numerator A_j y-rB_j is odd for j>=1 and the denominator is odd. Every intermediate state except the earliest is a three-unit because its own earlier integral predecessor satisfies 2^v y'-r=3a', with r a three-unit. The earliest three-unit condition is exactly the displayed congruence. Oddness of the next state guarantees that the prescribed v really is the exact valuation, not just a lower bound. All predecessors stay in C because d|r and each inverse branch multiplies residues by the unit 2^v/3 modulo d, an element of <2,3>.

Conversely, any truncated admissible path satisfies these interval and congruence conditions by its actual inverse recurrences. Thus the conditions characterize P_n^(V) exactly. For every residue z mod q take the union of the intervals belonging to it and merge overlapping or adjoining half-open intervals. This avoids all double-counting due to shared endpoints or different inverse words. Denote the resulting disjoint intervals by I_z. The endpoint set is exactly the integers y with y/r in I_z, odd, y mod d in C and y*r^(-1)=z mod q. The three-unit condition on y follows from the reverse word.

By CRT each fixed pair of z and a coset residue in C gives one odd residue class modulo 2qd. In a half-open interval (r*l,r*u] it contributes exactly

    floor((r*u-b)/(2qd))-floor((r*l-b)/(2qd)),

where b is that residue representative. Consequently, with M_n,V(X)=sum_z |I_z| (number of merged intervals) and

    D_n,V(X) = (1/(2q)) sum_z sum_(I in I_z) length(I),

we have the exact uniform upper bound

    |P_n^(V)| <= rho D_n,V(X)+g M_n,V(X).

Unlike direct enumeration of the numerator graph, the inverse interval calculation depends on n,V,X and not the absolute scale of r.

## 2. Uniform large-valuation tail

If an admissible path contains some forward valuation v>V, the state immediately after that step is at most

    r(3X+1)/2^(V+1).

In a fixed position of the path, each possible such intermediate state has at most one final endpoint, because subsequent iteration is deterministic. By the elementary coset count, there are at most rho(3X+1)/(3*2^(V+1))+2g possible such states. Taking the union over the n possible positions gives

    |P_n| <= rho C_n,V(X)+g E_n,V(X),
    C_n,V(X)=D_n,V(X)+n(3X+1)/(3*2^(V+1)),
    E_n,V(X)=M_n,V(X)+2n.                                  (1)

The bound counts endpoints, not the total number of inverse paths. No probabilistic assumption about valuations is made. For fixed X,n, increasing V makes the omitted tail small, although the number of merged intervals and hence the finite error can increase. The normalized truncated interval length and the tail term are nondecreasing as X increases. For any finite collection of X values the error can be bounded uniformly. This is a scale-uniform estimate and complements the previous exact but scale-dependent exit-tree dynamic program.

## 3. Application to sorted ranks and fixed product certificate

For a primitive positive rational cycle with t odd states, let m count its odd numerator states in A(X). The already kernel-verified abstract successor_region_capacity theorem gives

    (n+1)m <= n*t+|P_n|.

Together with (1), this implies

    (n+1)m <= n*t+rho C_n,V(X)+g E_n,V(X).                    (2)

Theorem. Fix d and g. For sufficiently large primitive shortened period k with 10000t<=3693k, one has rho/k>5/4. The thresholds below are explicit. For d=1, k>=87,980,001 suffices.

Suppose instead rho<=5k/4. Set M=20000, T=7386, R=25000, V=8, U=ceil(R/9)=2778, h=249g, and N=ceil(k/M). Then rho<=RN, t<=TN and k>=MN-M+1.

The multiplier identity is

    2^k=product_i (3+r/A_i),

where A_i are the sorted distinct odd numerators. Let x_i=A_i/r. Bound the first at most h factors by (r+3)^h. For subsequent ranks i=h+l, the elementary bound c*A_i>=3i-6g implies c*A_i>=3l. As rho<=9UN, the first block of N ranks after h has product at most

    3^N binom((U+1)N,N)
    <= [3 (U+1)^(U+1)/U^U]^N.

This follows from the nth-term binomial bound previously used, with N in place of n. Pad partial and empty blocks by extra upper bounds >=1. For subsequent blocks indexed j=1,...,T-1, every rank i>=h+jN+1 has the earlier one-step lower bound

    x_i >= x_j^old = max(G_*^(-1)(j/R), F_*^(-1)(max(0,2j-T)/R)),

using the piecewise-linear envelopes in Companion-chain-capacity.md and h>=4g.

Now choose a fixed grid X in {1/100,...,300/100}. For each depth n=2,3, compute C_n,8(X) and E_n,8(X) exactly. The executed computation gives maximum errors 130 and 994 respectively on this grid. Hence (n+1)h>=g E_n,8(X). If x_i<=X then the corresponding region contains at least i selected states; (2) implies

    (n+1)i <= n*T*N+R*N*C_n,8(X)+g E_n,8(X).

This is impossible if C_n,8(X)<((n+1)j-nT)/R. Let x_j^new be the maximum of x_j^old and all such grid thresholds, for n=2,3. Then x_i>=x_j^new. The grid choice is exact (strict rational comparison); a grid point is used only when the strict inequality holds. Because the C_n,8 grid values are nondecreasing, binary search selects the largest permissible grid point if one exists. Thus all subsequent block factors are bounded by 3+1/x_j^new, and

    2^k <= (r+3)^h Q^N,
    Q = [3 (U+1)^(U+1)/U^U] product_(j=1)^(T-1)(3+1/x_j^new).

Exact integer arithmetic verifies Q<2^19990. The previous one-step bounds alone, on the same block parameters, give Q_old>2^20000; they do not certify this stronger constant via this calculation. The multi-step ranks strictly improve 1551 blocks, and adding the depth-3 bound strictly improves 1170 over the combination with depth 2.

Choose K=ceil(Rd/g) and N0>=2h with 10N0-M+1>=0 and

    (K*N0+3)^h <= 2^(10N0-M+1).

Such N0 exists for fixed d,g. For N>=N0 this inequality persists, since ((K(N+1)+3)/(KN+3))^h <= (1+1/N)^h<=2 by a geometric series bound, while the right side grows by 1024. Since r<=KN,

    2^k <= (r+3)^h Q^N < 2^(10N-M+1) 2^(19990N)
         = 2^(MN-M+1) <= 2^k,

a contradiction whenever k>=M(N0-1)+1. This is a theorem for all periods above the explicit threshold, conditional only on the proved inequalities and the fixed exact arithmetic certificate. It is not a finite search over possible large periods.

## 4. Conditional application to hypothetical positive integer cycles

The small-seed computation for 1..1000 and the inequality 3001^6307<2^10000*1000^6307 were re-executed, ensuring the necessary 10000t<3693k for a hypothetical positive nontrivial scalar cycle's complement. The previous external premise 53k>11550000000000 (Hercher Corollary 29, Barina verification; see Companion-period-bound.md) exceeds each threshold below. The external results were not independently reproduced.

| d | g | minimum k for certificate | excluded r <= |
|---:|---:|---:|---:|
| 1 | 1 | 87980001 | 272405660377 |
| 5 | 4 | 175980001 | 340507075471 |
| 7 | 6 | 239020001 | 317806603773 |
| 23 | 11 | 219100001 | 569575471698 |
| 47 | 23 | 458140001 | 556655045118 |
| 73 | 36 | 717100001 | 552378144654 |
| 1081 | 253 | 5039740001 | 1163915094339 |

The general row has no additional divisor assumption. The other rows require d|r. These are lower bounds on a hypothetical companion denominator; no contradiction with a companion upper bound is obtained.

## 5. Executed exact checks

    python experiments/companion_multistep.py

Executed locally using Python integers and Fraction arithmetic. The 300-point grid for each of depths 2 and 3, cutoff 8, gives exact rational envelope values and the fixed integer product comparison. Separately the interval-union membership test and CRT counts were compared to brute distinct endpoint sets over 270 finite regions for each of depths 1,2,3, at each of two cutoffs. At V=8, 810 depth checks passed (9415 full endpoints counted across checks and 9415 truncated; no strict tail cases). To explicitly exercise omitted valuations, repeated the same comparisons at V=2: 810 depth checks, 4615 truncated endpoint occurrences against 9415 full; 584 strictly smaller truncated counts. All assertions passed, including 816 checks per cutoff that entire internal cycles remain in each full successor region. These endpoint totals count occurrences across regions, not unique states globally. Direct small scalar seed check: 1000 seeds, maximum 113 shortened steps.

The locally executed files have Git blob hashes 5b871526a40a6de2a9f358656dc09dcff4a88b71 (script) and d9eb5be0ad8ae771e29337bdb2f2cad15c748493 (output); these exact blobs were committed.

## 6. Lean, prior art, and next direction

Actual GitHub CI run 49285052932 at 95120f0, job 151637427249, was checked. It completed 8,969 build jobs and audited 303 declarations under the standard allowlist; successor_distinct_capacity and successor_region_capacity print only standard allowed axioms. This verifies the abstract finite-set implication used in section 3, not the inverse word, CRT, tail, or numerical product proofs. No new Lean source is introduced. Local Lean/lake absent; the revised manuscript is not compiled in this pass.

Classical inverse Collatz path residue methods are established in Applegate and Lagarias, Density Bounds for the 3x+1 Problem I: Tree-Search Method (1995), and related inverse tree literature (https://websites.umich.edu/~lagarias/doc/applegateI.pdf). The particular merged endpoint intervals for threshold-restricted generalized cycles and their use in the block product certificate have not been independently reviewed; no novelty claim.

The principal outstanding problem is not a better lower-bound constant: r can still be exponentially large and no full-integrality constraint forcing a conflicting upper bound is proved. Next seek an obstruction connecting the original scalar carry divisibility to the companion multi-step regions, or formalize the exact inverse-word lemma in Lean. Scalar divergence is separate and untouched. Main remains unchanged.
