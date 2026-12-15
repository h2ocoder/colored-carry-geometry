# Logarithmic separation of consecutive projective records

14 December 2026. Paper proof with a published Diophantine input and exact finite arithmetic. Continues [Consecutive-pair-determinant.md](Consecutive-pair-determinant.md). All statements concern single-even complete runs and two consecutive fully flanked maximal expanding stretches with identical paired projective records at distinct states. Neither general scalar question is resolved.

## 1. A gap for arbitrary same-clock motifs

Use the previous notation: expanding words have S odd steps and r labels, K=S+r, N=3^S, D=2^K, positive carries c=kg and c'=hg, g=gcd(c,c'), gcd(h,k)=1. Both reduced shifts c/(N-D), c'/(N-D) belong to (1/3,1]. Let the common following contraction have length v>=1, A=3^v, B=4^v. Put

    lambda=h/k=c'/c, R=AN/(BD), e=|lambda-1|,
    Delta=BDh-ANk, d=Delta/(ANk).

The determinant theorem requires 0<5 Delta<=g. Since g<=|c'-c| and c<N,

    0<d<=g^2/(5ANc)<=e^2/(5A).
    lambda=R(1+d).

Independently d<=c/(5AN)<1/5, and 1/3<lambda<3. Hence R>1/4. Since R=(N/D)(3/4)^v and N/D<=(3/2)^S, we get v<2S+5 from (4/3)^2>3/2 and (4/3)^5>4. In particular S+v<6S and K+2v<=2(S+v)<12S for S>=2.

If e<=1/2, then |log lambda|<=2e and log(1+d)<=d; consequently

    |log R|<=3e,       |R-1|<=2e.

For the second inequality use |lambda-R|=lambda*d/(1+d)<= (3/2)d. The homogeneous slope is a ratio of a positive power of three and a positive power of two, so it is not one.

Use the absolute irrationality measure in J. C. Lagarias, *Ternary expansions of powers of 2*, J. London Math. Soc. 79 (2009), 562--588, Lemma 2.2(i), equation (2.4), https://arxiv.org/pdf/math/0512006 (v4, printed p.10, visually checked): for every integer p and positive integer q, |log_3 2-p/q|>=1/(1200 q^14.3). It derives from Rhin via Simons--de Weger. This is a bound for all rational approximants, not a cycle-specific application of Lemma 12. Substitute q=K+2v and p=S+v and multiply by q log 3. Since log 3>1,

    |log R|>1/(1200*(12S)^14).

Thus any distinct consecutive repetition must satisfy e>1/(3600*(12S)^14); for e>1/2 the same assertion is automatic. This is a quantitative separation of carry ratios, not the desired universal determinant gap. In particular no repeated record with nearly equal carries can evade the bound just by taking very large integer endpoints.

## 2. Shared expanding prefix

Let the two words share a prefix whose homogeneous slope is P>=1, and let W=N/D be their common full expanding slope. Their suffixes have identical slope W/P, since the clock counts agree. For an expanding word with slope W, c/N=(1-1/W)p where p is its effective shift. Composition after a fixed prefix shows that the two normalized carries c/N differ by at most

    (2/3)*(1/P-1/W).

Indeed the suffix shift is in (1/3,1] (if the suffix is empty its contribution is zero); after multiplication by the inverse prefix slope its variation is at most (2/3)(1/P-1/W). Divide by c/N>(1-1/W)/3. Since (1/P-1/W)/(1-1/W)<=1/P, we have e<=2/P. Combining with section 1 gives

    P < 7200*(12S)^14.

The product of the slopes of a prefix containing T odd steps is at least (9/8)^(T/2), because each label a>=2 contributes (3/2)^a/2 >= (9/8)^(a/2). Hence the common expanding prefix has O(log S) odd steps. This forbids arbitrarily long common prefixes relative to the size of the whole motif, independent of initial height.

## 3. Long first labels, without a common prefix

For a single label a, put R_a=3^a/2^(a+1). Its effective shift is 1/3+1/[12(R_a-1)]. For an arbitrary expanding word beginning with this label, write W=R_a W_tail. The normalized carry satisfies

    c/N = (1-1/W)/3 + 1/(12 R_a)
                       + ((1-1/W_tail)/R_a)*(p_tail-1/3).

For an empty tail the last term is zero. Otherwise 0<p_tail-1/3<=2/3. Hence the full shift differs from 1/3 by at most (3/4)/(R_a(1-1/W)). If both first labels are at least a0>=4, both shifts lie in this common interval with R_a replaced by R_a0; divide their difference by the first shift (>1/3). Since W>=R_a0>=2,

    e <= (9/4)/(R_a0*(1-1/W)) <= 9*(2/3)^a0.

If both first labels are at least ceil(S/3) and S>=24, the upper bound is less than 1/2. Sections 1 and 3 give necessary |log R|<=27*(2/3)^ceil(S/3). At S>=1100 this contradicts Lagarias: the script verifies the three initial inequalities 32400*(12S)^14*2^ceil(S/3)<3^ceil(S/3) for S=1100,1101,1102 and verifies 2*(1103)^14<3*1100^14. The ratio improves on each increment by three. This proves the entire infinite tail, not a search cutoff.

For 24<=S<1100, the weaker necessary |R-1|<=18*(2/3)^ceil(S/3) can be tested without enumerating motifs. The label count r is at most 1+floor((S-ceil(S/3))/2). At any such (S,r), R(v)=3^(S+v)/2^(S+r+2v) strictly decreases with v. Check only the closest v>=1 below and above one (the first v with R<=1 and the preceding v if positive). Cross-multiplication is exact. The executed script checked 202,109 clock groups; 310 nearby clock triples remained, all S<=60. Therefore **any distinct consecutive paired-record repetition for which both first labels are at least ceil(S/3) has S<=60**, regardless of the number of later labels. Cases S<24 were not needed for this assertion. This does not rule out those remaining small-complexity motifs with more than two labels.

## 4. Complete exclusion for balanced two-label pairs

For two labels (a,S-a) the affine carry is exactly

    c_a = 3^S/3 - 2^S + 3^(S-a-1)*2^(a-1).

In particular distinct first labels give distinct carries. If both first labels are at least a0, for S>=6 the carry ratio obeys

    e <= ((1/3)*(2/3)^(a0-1))/(1-D/N) <= (2/3)^a0,

since D=2^(S+2), D/N<=1/2. Thus use |R-1|<=2*(2/3)^a0 in the finite certificate. For S>=1100 use the already proved broad result. Below that, for a0=max(2,ceil(S/3)), skip groups having fewer than two words. Check S<6 directly and apply the tighter slope test to all other groups. Exactly 21 S values survive the prefilter (maximum 29). In each remaining group enumerate all ordered distinct carry pairs and test the least positive determinant as v varies. Once Delta>0, the next value Delta(v+1)=3 Delta(v)+4^v D h>g, so no subsequent v can qualify. No pair had 5 Delta<=g.

This proves an all-scale exclusion: **two different two-label motifs with both first labels >=ceil(S/3) cannot form consecutive copies of a paired projective record at distinct positive states.** In particular it excludes all members of the previously constructed unbounded-common-content reversal family C_(m+1) C_(2m+1), C_(2m+1) C_(m+1), in either order, as consecutive equal paired records. Those open integral segments exist, but cannot have the additional recurrence property. The result is not a scalar cycle exclusion: a primitive cycle need not have such a repeated record.

## 5. Executed checks and scope

Run from the repository root:

    python3 experiments/repeated_prefix_gap.py > reproduced.json
    diff -u experiments/repeated_prefix_gap_results.json reproduced.json

Executed locally with standard-library Python and exact integers: the three initial tail inequalities and the induction comparison passed; 202,109 broad clock groups were checked, with 310 nearby clock triples and largest S=60; 1,095 two-label clock groups below the tail cutoff had at least two words, of which 1,074 were excluded by the sharper slope test; 1,890 ordered distinct-carry pairs in the remaining groups were checked, none satisfied 5 Delta<=g. The explicit formula for the carry was compared to affine composition in the residual groups. The tighter ratio inequality was checked for those pairs with S>=6. No actual repeated-record witness was found or replayed. These are arithmetic checks, not a new simulation of arbitrary Collatz seeds. No kernel verification of the new statements. The prior determinant bound, affine word formula, and logarithmic measure are not new external results; novelty of this specific restricted exclusion is unestablished.

Next: attack the remaining motifs with a small first label (or the finite clock triples S<=60 with more than two labels), exploiting exact normalized carry intervals at fixed label counts. An all-scale gap for all shared-clock words is still unproved. The earlier critical-dimension and complementary rational product sections remain in the manuscript. Neither primitive positive cycles nor scalar divergence is settled.
