# Effective sparse-prefix gaps for repeated projective windows

December 14, 2026. Paper proof using the published real-field Matveev bound and exact finite tests of the elementary ingredients. Continues Ternary-carry-trees.md and Repeat-compressed-projective-windows.md. This is an effective bound on expanded label counts, not an effective bound on repeat-compressed complexity, nor a general cycle or divergence exclusion.

## 1. Sparse normalized carry truncations

For a word w of r expanding labels a_i>=2, let S=sum a_i, K=S+r, N=3^S, D=2^K, and let P_i=sum of the first i labels. The sparse identity from the preceding notes gives

    f_w=c_w/N = 1/3 - D/(4N) + sum_(i=1)^(r-1) 2^(P_i+i-2)/3^(P_i+1).

For two words with equal clocks, order the union of their internal cut counts, adjoining 0 and S. For consecutive entries T<u, define

    f_w(T)=1/3 + sum_(P_i<=T) 2^(P_i+i-2)/3^(P_i+1).

Then 1/3<=f_w(T)<1, since all included terms are positive and the full positive sum is f_w+D/(4N)<=1-3D/(4N). With q0=sqrt(8/9), each internal term is at most q0^P_i/12 (i<=P_i/2), successive cut counts in either word differ by at least two, and D/N<=q0^S. Therefore

    |f_w-f_w(T)| <= (1/12)*q0^u/(1-q0^2) + q0^S/4 <= q0^u.

This bound also holds if one or both words have no remaining internal cut. The integer 3^(T+1)*f_w(T) is positive and strictly smaller than 3^(T+1). For the ratio lambda_T=f_w'(T)/f_w(T), the absolute ternary valuation is at most T, and its rational logarithmic height is <=(T+1)log 3. The true ratio lambda=c'/c lies in (1/3,3) from the shift bounds at common N,D. Subtract the ratios to obtain

    |lambda_T-lambda| <= (1+lambda)q0^u/f_w(T) < 12 q0^u.

In particular lambda_T cannot equal a positive ratio 3^a/2^d with a>T. The ternary valuation proves this nonvanishing regardless of the number of terms retained. This uses fixed clocks and the specific single-even expanding carry formula.

## 2. External effective input

Use the real-field form of Matveev (2000) as stated in Garcia Lomeli and Hernandez Hernandez, *Powers of two as sums of two Padovan numbers*, INTEGERS 18 (2018), A84, Theorem 4, printed p.3, https://math.colgate.edu/~integers/s84/s84.pdf (page visually checked). The standard application of gap estimates to sparse exponential sums is prior art; the truncation and valuation here are tailored to normalized Collatz carries. Novelty is not established.

For nonzero Gamma=alpha_1^b1 ... alpha_t^bt - 1 over the positive rationals, the cited bound is

    log |Gamma| > -1.4*30^(t+3)*t^(4.5)*(1+log B)*prod A_i,

where B bounds the absolute integer exponents and A_i bounds the logarithmic height, absolute natural log and 0.16. For Gamma=lambda_T 2^d/3^a-1, a>T, take A_1=1, A_2=2, A_3=2(T+1). If lambda_T=1, use t=2 and omit it. The preceding height and valuation show that for B>=max(a,d,1),

    log |Gamma| > -10^12*(T+1)*(1+log B).

The rational comparison 1.4*30^6*162*4 < 10^12 bounds the t=3 constant since 3^4.5<162. This is a published theorem used as an input, not a computational or Lean verification of it.

## 3. Single consecutive pair

Let the two distinct fully flanked single-motif records be as in Consecutive-pair-determinant.md, with c=kg,c'=hg, gcd(h,k)=1, A=3^v, B0=4^v, R=AN/(B0D), and Delta=B0 D h-A N k. We know 0<5 Delta<=g. Thus

    delta=lambda/R-1=Delta/(ANk) <= 1/(5A).

As 1/3<lambda<3, this implies R>1/4 and R<3. From N/D>=(3/2^(3/2))^S and (3/2^(3/2))^6=729/512>4/3 we obtain v>S/6-4; from R>1/4 and (4/3)^2>3/2, (4/3)^5>4 we obtain v<2S+5. In particular both exponents S+v,K+2v are less than 12S. Since 3^(-1/6)<q0 and u<=S,

    delta < 17 q0^u,
    |lambda_T/R-1| < 65 q0^u < 65 exp(-u/20).

The last inequality uses log(9/8)>1/9. Matveev with B=12S and a=S+v>T yields

    u+1 < 10^14*(T+1)*(1+log(12S)).

Iterate from T=0 to the terminal cut S. There are at most 2r-2 internal cuts across the two words and therefore at most 2r-1 intervals. Necessarily

    S+1 <= [10^14*(1+log(12S))]^(2r-1).

This proves effective finiteness of the odd count for fixed expanded label count r, with no restriction on label sizes, and a necessary r=Omega(log S/log log S) as S grows. It does not exclude every r, nor every two-copy pair of bounded r, without a finite search or tighter theorem. A repeated projective pair must have actual carry proportionality, not just identical clocks.

## 4. Multi-motif windows

Let two consecutive copies of an identical paired projective record of b stretches have distinct starting states and full maximal flanks, as in the earlier rigidity theorem. Write S_i,r_i for corresponding expansion clocks and label counts, S=sum S_i, U=sum contraction lengths v_i, K=S+sum r_i, X=3^(S+U), Y=2^(K+2U), R=X/Y. Let lambda be the common endpoint/carry scale, 1/3<lambda<3, and H the smallest valley in the first copy. The exact multiplier distortion gives

    0<delta=lambda/R-1=product_i(1+c_i/(N_i*y_i))-1 <= (2^b-1)/H.
    1/(3*2^b)<R<3.

Each factor is less than two because c_i<N_i and y_i>=1. As before U>S/6-4. The lower bound on R gives (4/3)^U<3*2^b*(3/2)^S; hence U<2S+5+3b, using (4/3)^3>2. Since b<=S/2, both total exponents S+U and K+2U are less than 16S.

Start at the valley attaining H and follow one full rotated window into the second copy. The final valley is lambda H by projective rigidity. It is crucial that this is an actual legal rotated arc, not a cyclic identification of H with lambda H. Every contraction output on this arc satisfies y>=5*3^v by maximal flanks. Expansions increase the normalized height, while each contraction of length v multiplies by (3/4)^v. For each contraction length v, with P the sum of lengths strictly after it on the arc, the final endpoint is at least 5*3^v*(3/4)^P. Set t=log_3(lambda H/5). Enumerate backwards: v<=t+(log_3 4-1)P. The next partial sum is at most (log_3 4)P+t. Iteration from zero gives

    U <= C_b*t, C_b=sum_(j=0)^(b-1)(log_3 4)^j < 2^b.

Consequently H>(5/3)*3^(U/2^b), and (using U>S/6-4 and log 3>1)

    delta < 6*2^b exp(-S/(6*2^b)).

For each corresponding expansion pair apply section 1 with its own cut counts T<u<=S_i. The ratio of its carries equals lambda. The uniform total multiplier R and the distortion estimate yield

    |lambda_T/R-1| < 36*2^b*q0^u + 6*2^b exp(-S/(6*2^b))
                  <= 42*2^b exp(-u/(20*2^b)).

Nonvanishing follows because v3(R)=S+U>T even for this total slope. Apply section 2 with B=16S. Taking logs, multiplying by 20*2^b, and bounding the additive logarithm (log 42+b log 2<5+b) gives

    u+1 < L_b*(T+1),    L_b=10^14*4^b*(1+log(16S)).

Thus each expansion satisfies S_i+1<=L_b^(2r_i-1). For r=max r_i, choose S_i>=S/b to conclude

    1+S/b <= [10^14*4^b*(1+log(16S))]^(2r-1).

**Effective finiteness at fixed b,r.** Put d=2r-1 and S_0=(10^17*4^b*(b+1)^2*d^2)^d. From the inequality we need S^(1/d)<=b L_b. At S_0, use log 10<3, log 4<2, log(b+1)<=b, log d<=d to bound 1+log(16S_0)<(57+4b)d^2. The comparison b(57+4b)<1000(b+1)^2 gives S_0^(1/d)>b L_b(S_0). The quotient S^(1/d)/(1+log(16S)) is increasing once 1+log(16S)>d, which holds at and beyond S_0. Thus S<S_0, and U is also bounded by the explicit linear inequality above. There are finitely many possible expanded words and contraction lengths. For each pair of presentations, the carry ratio fixes lambda and the total first-copy affine map has positive carry C, so (X*y+C)/Y=lambda*y has at most one solution. This is an effective finite search reduction, but the enormous residual range has NOT been enumerated.

When b is fixed, r=Omega(log S/log log S). More generally the sum of all expansion label counts ell=sum r_i is Omega(sqrt(log S)) as S increases, even when b varies: b,r<=ell, and taking logs of the necessary inequality gives log S<=log ell+2ell*(14 log 10+ell log 4+log(1+log(16S))). If ell=o(sqrt(log S)) the right side is o(log S), a contradiction. This conclusion applies only to identical consecutive paired records, not to arbitrary scalar trajectories or all primitive cycles.

## 5. Observed tests, scope and next step

Run with Node.js (standard-library BigInt):
    
    node experiments/effective_prefix_gap.js > reproduced.json
    node experiments/effective_multiwindow_gap.js > reproduced-multi.json

Compare with the corresponding committed results files. The exact function saved in the first script was executed on all 1581 expanding words with 4<=S<=16 and r>=2, and on 250 seeded pairs with permuted larger labels. In total 76,136 unordered distinct pairs were checked in one orientation each, with maximum S=1099. All 1,085,232 prefix-tail checks, 542,616 ratio-tail and ternary-nonvanishing checks passed. Least positive determinants did not meet 5 Delta<=g; this is a one-orientation finite test and not a new exhaustive exclusion for both orientations. The second executed exact function CRT-reconstructed 150 open two-window examples with same corresponding clocks but not necessarily the same projective record, replaying 5,824 raw complete runs; 832 maximal contraction floors, 416 rotated arc floor checks and 1,996 total-slope nonvanishing checks passed. The tests do not verify the external transcendence theorem, its asymptotic inference, or any actual repeated-record trajectory.

The old S-unit theorem remains stronger in scope for fixed repeat-compressed budgets (unbounded repetition exponents); the new theorem is effective for fixed **expanded** label counts, and supplies explicit rate inequalities when those counts grow. The constants here are deliberately coarse and no useful small residual cutoff is claimed. There is no proof forcing paired-record recurrence, so neither scalar problem is solved. Next seek a smaller explicit gap via rational approximants at early cuts or effective repeated-base truncations. Independently audit the sparse identities and formalize the elementary truncation and valuation steps before claiming kernel verification. No Lean source changes. CI at 574747d rechecked from actual run 49451903350 job 152227164367: 1059 jobs, 907 audited declarations, lint skipped. Critical dimension and complementary product already in manuscript; no manuscript compile claimed.
