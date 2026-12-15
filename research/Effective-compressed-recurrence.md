# Effective recurrence bounds at fixed repeat-compressed complexity

14 December 2026. Paper proof extending [Effective-prefix-gaps.md](Effective-prefix-gaps.md) and the earlier qualitative [Repeat-compressed-projective-windows.md](Repeat-compressed-projective-windows.md). The result concerns two consecutive identical paired records with distinct states, not arbitrary repeated symbolic words. It uses Matveev's published logarithmic-form estimate. Neither general scalar problem is resolved.

## 1. Truncating a compressed word

An expanding label is a>=2 with normalized map C_a(x)=(3^a x+3^(a-1)-2^(a-1))/2^(a+1). A nonempty expanding word W has coefficients N_W,D_W,c_W, where N_W=3^S_W and D_W=2^K_W, with K_W<=3S_W/2. Define

    f_W=c_W/N_W, rho_W=D_W/N_W, p_W=c_W/(N_W-D_W),
    q0=sqrt(8/9).

We have 1/3<p_W<=1 and rho_W<=q0^S_W. Concatenation satisfies f_(UV)=f_U+rho_U*f_V and rho_(UV)=rho_U*rho_V. The empty word has f=0,rho=1. Repetition satisfies f_(U^t)=p_U*(1-rho_U^t).

Write W=U_1^t_1 ... U_m^t_m. The complexity budget j=sum_i len(U_i) charges the expanded labels of each base once, irrespective of multiplicity. For block i put L_i=sum_(h<i)t_h S_(U_h). Mark the odd-count position 0 and, in each block, all complete-label cuts of its FIRST base copy, including its end, and the end L_i+t_i S_(U_i) of the entire block. Remove duplicates. The resulting list ends at S_W and has at most 2j intervals. These are positions in the expanded odd-count clock, not ordinary Collatz times.

For two equal-clock words W,W', take the sorted union of these marked positions. If T<u are consecutive union positions, approximate each word at T as follows. In W let P be the completed compressed-block prefix and let U^t be the next block containing T (choose the next block at a boundary). Put L=S_P, m=T-L.

* If m<S_U, use the ordinary sparse carry truncation F_U(m): the term 1/3 plus positive cut terms of U through odd count m, omitting the terminal negative term. Define fhat_W(T)=f_P+rho_P F_U(m).
* If m>=S_U, set fhat_W(T)=f_P+rho_P p_U. This replaces the remaining copies of U by the infinite geometric sum, not by a finite expanded word.

In the first case the rational F_U(m) has denominator 3^(m+1) and lies in [1/3,1); in the second p_U is a positive rational with denominator dividing N_U-D_U and lies in (1/3,1]. Since f_P lies between (1-rho_P)/3 and 1-rho_P (including the empty prefix), in both cases

    1/3 <= fhat_W(T) <= 1,
    fhat_W(T)=n/d, 0<n<=d<=3^(T+1).

Indeed the first case uses denominator 3^L*3^(m+1); the second uses 3^L*(N_U-D_U)<3^(L+S_U)<=3^T. Equality fhat=1 is possible, e.g. a repeated C_2 block. Do not use a strict upper bound.

In the first case the next marked position of W is at most L+S_U. The ordinary sparse-prefix tail bound from Effective-prefix-gaps.md gives |F_U(m)-f_U|<=q0^(u-L), because the next union position u cannot be later than the next cut of U. The remaining expanded suffix after the first base contributes at most rho_U<=q0^S_U. In the second case the remaining suffix contributes rho_U^t times the difference of its normalized carry and p_U, whose absolute value is at most one; u cannot exceed the block end. Multiplying by rho_P<=q0^L gives in either case

    |fhat_W(T)-f_W| <= 2 q0^u.

This holds for all consecutive union positions including those belonging to the other word only. The entire repeat multiplicity has added at most one extra marked position per base, while the approximation error after entering the infinite-base regime decreases with the entire repeated-block length.

## 2. Approximating the carry ratio

Suppose W,W' share S_W and K_W, so lambda=c_W'/c_W=f_W'/f_W is in (1/3,3). Set lambda_T=fhat_W'(T)/fhat_W(T). Then

    |lambda_T-lambda| <= 24 q0^u,
    1/3<=lambda_T<=3,
    h(lambda_T)<=2(T+1) log 3,
    |v3(lambda_T)|<=2(T+1).

Here h is rational logarithmic height. The last two inequalities follow by cross-multiplying the bounded positive numerators and denominators; reducing the fraction cannot increase either bound. The first follows by subtraction of ratios and fhat_W(T)>=1/3. Thus lambda_T cannot equal 3^a/2^d if a>2(T+1). We will only use T<S_W/3, not near the end of a motif. This restriction handles the possible ternary cancellation introduced by infinite-base rational shifts.

## 3. Effective bound for an entire paired window

Take two consecutive identical fully flanked paired projective records at distinct states with b>=1 expanding stretches per copy. Let S=sum_i S_i be the expanded odd count of the expansions in one copy, U the total contraction length, K the total shortened length of expansions, and R=3^(S+U)/2^(K+2U). Corresponding expansion clocks agree and all carry ratios equal a common lambda in (1/3,3). Let J be the combined sum of base label counts across both copies of all expanding stretches. In particular J>=2b.

We use the elementary rotated-window floor proved in Effective-prefix-gaps.md: let H be the smallest valley of the first copy. Follow one full rotated window from H into the second copy, ending at lambda H. Each of the b maximal contraction outputs is at least 5*3^v for its contraction length v. Backward propagation of these floors gives U<=C_b log_3(lambda H/5), C_b=sum_(j<b)(log_3 4)^j<2^b. The distortion identity and slope estimates then give

    0<delta=lambda/R-1<6*2^b exp(-S/(6*2^b)),
    1/(3*2^b)<R<3,
    S/6-4<U<2S+5+3b,
    max(S+U,K+2U)<16S.

These statements are for actual paired recurrence, not for the independently constructed open-window test data.

Choose any corresponding pair of expansion stretches W_i,W_i'. For consecutive union positions T<u<=S_i use the compressed approximation from section 1, only while T<S_i/3. If S>=6, then 2(T+1)<S+U, so lambda_T differs from the full window multiplier R by its ternary valuation. Combining the approximation with delta gives

    |lambda_T/R-1| < 78*2^b exp(-u/(20*2^b)).

Indeed q0<exp(-1/20), 1/R<3*2^b and u<=S. Apply Matveev's theorem in the real rational field to lambda_T*2^(K+2U)*3^(-S-U)-1. With B=16S, degree one and height parameters 1,2,3(T+1), the cited estimate (Garcia Lomeli and Hernandez Hernandez, INTEGERS 18 (2018), A84, Theorem 4, p.3, https://math.colgate.edu/~integers/s84/s84.pdf; visually rechecked) gives

    log|lambda_T/R-1| > -2*10^12*(T+1)*(1+log(16S)).

If lambda_T=1, omit it and use the smaller two-log constant. The constant follows from 1.4*30^6*162*6<2*10^12, using 3^4.5<162. The rational height bound also controls the absolute logarithm. This is an external effective theorem; it is not proved by the finite tests.

Taking logarithms of the upper bound and comparing, we have

    u+1 < L_b*(T+1),  L_b=10^15*4^b*(1+log(16S)).

Iterate from T=0 until the FIRST marked position u>=S_i/3. All applications have T<S_i/3, so the nonvanishing proof is valid at every iteration. The number of union intervals is at most 2J_i where J_i is the combined base label count for the two corresponding stretches. Therefore

    1+S_i/3 <= L_b^(2J_i).

Choosing a stretch with S_i>=S/b and J_i<=J proves the necessary inequality

    1+S/(3b) <= [10^15*4^b*(1+log(16S))]^(2J).

When S<6 the displayed inequality holds trivially. It is an effective bound on repeat-compressed complexity, not merely expanded labels, and holds for arbitrarily large individual labels and repeat exponents.

For an explicit finite cutoff set d=2J and S_0=(10^18*4^b*(b+1)^2*d^2)^d. At S_0, 1+log(16S_0)<(61+4b)d^2, using log10<3, log4<2, log(b+1)<=b and log d<=d. Since 3b(61+4b)<1000(b+1)^2, S_0^(1/d)>3b L_b(S_0). The ratio S^(1/d)/(1+log(16S)) increases for S>=S_0 by differentiation (1+log(16S_0)>d). This contradicts the necessary S^(1/d)<=3b L_b(S). Thus S<S_0. Together with U<2S+5+3b this is an effective finite search reduction at fixed J (b<=J/2); a uniform cutoff follows by replacing b by J. There are finitely many expanded words and contraction lengths, and each pair fixes lambda. The first-copy total positive affine carry C fixes at most one initial state by (X*y+C)/Y=lambda*y. The enormous residual search is NOT performed.

For fixed b, taking logs gives J=Omega(log S/log log S) along any unbounded family of two-copy recurrences. Even when b varies, J=Omega(sqrt(log S)): if J=o(sqrt(log S)), then b<=J/2 and the log of the right side, plus log(3b), is o(log S). These are necessary conditions on recurrences, not on every nonrepeating trajectory.

## 4. Exact finite checks and limits

Run from the repository root:

    node experiments/effective_compressed_prefix.js > reproduced.json
    diff -u experiments/effective_compressed_prefix_results.json reproduced.json

Executed deterministic BigInt checks over 182 pairs of compressed presentations (12 identical carry pairs, which are deliberately retained for approximation tests), including explicit repeats of multiplicity 1000, 700 and 2000. The words have equal clocks by construction. Largest S=7800, largest expanded label count 2700, largest combined budget 28. Checked 2752 union intervals, 2730 first-base truncations, 2774 infinite-base truncations, 2752 ratio tails, 1547 nonvanishing inequalities with S>=6 and T<S/3, and 389 gaps of length at least 100. In the finite test nonvanishing uses seeded positive U; it does not assert a repeated projective trajectory. An initial assertion requiring fhat<1 failed on a legitimate boundary case; correcting it to <=1 made the full rerun pass, including eight unit approximations. Squared error bounds are exact integer inequalities (q0^2=8/9). The marked intervals save 34464 expanded label-cut charges over this sample relative to counting both words separately. This is not a timing benchmark or a recurrence census.

The previous ineffective finiteness theorem at fixed repeat-compressed budget is now effective via a different proof. The explicit cutoff is too large for naive enumeration, and we did not find a distinct repeated projective witness. The new result does not force recurrence, establish small complexity for hypothetical scalar cycles, or exclude all pairs. Infinite cube-free symbolic words remain an obstruction to a forced-cube strategy. The standard geometric-series affine identity and Matveev gap technique are prior art; priority of the specific Collatz specialization remains unestablished. No new Lean proof, no manuscript compilation. CI checkpoint 574747d actual run 49451903350 job 152227164367 was re-read: 1059 jobs and 907 audited declarations, lint skipped. Next exploit nonvanishing for sharper rational approximants, or use constraints on actual distinct repeated windows instead of seeking recurrence from symbolic complexity alone.
