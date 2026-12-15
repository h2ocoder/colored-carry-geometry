# Edit-robust factor packing and joint prime congruences

15 December 2026. Paper proof and executed exact finite checks. Extends Mechanical-factor-budgets.md and the previously committed factor_extremal.py experiment. Both scalar questions remain open.

## 1. Allow insertions, deletions and changes of slope

Let w be the n observed parity bits of x_0,...,x_n, where the n positive integer inputs are distinct. The map can be T_Q, with fixed positive odd Q in the numerator recurrence. Let a reference be a concatenation of finitely many nonempty mechanical words, of arbitrary slopes in [0,1], intercepts and lengths. Lower mechanical convention suffices; upper mechanical factors are also in the same finite language by taking a sufficiently small one-sided shift of the intercept. For any supplied alignment of the reference to w, let E be the number of inserted, deleted and substituted bits plus the number of boundaries between its reference pieces. No requirement of equal lengths, equal counts, or a predetermined reference. We minimize nothing in the proof; it applies to every alignment and hence to the least such cost.

Group the alignment columns by the next produced bit of w: all preceding deletions and boundary markers belong to that bit. Trailing markers can be ignored (they are still included in E). Each produced bit has a nonnegative integer cost, and their total is <=E. A length-l nonwrapping factor of w has assigned cost c_i given by the sum on its l bits. Its aligned reference is a contiguous substring of length k between max(0,l-c_i) and l+c_i; it is a concatenation of at most c_i+1 mechanical factors and can be edited to the actual factor using at most c_i operations. In particular the number of crossed boundaries and the number of edits are each <=c_i (we may overcount by allowing each independently <=c_i when counting the language). Every alignment cost is charged at most l times over all nonwrapping starts, so sum c_i<=lE. No independent-window hypothesis.

Let B_l(e) be the universal finite language of l-bit words obtainable from at most e+1 mechanical pieces by edits, with number of boundaries plus number of edits <=e. Include the empty reference as a convention; for the asymptotic we use e<l. An elementary upper bound, with integer ceilings for exact use, is

    P_l(e) = (2e+1) [sum_(j=0)^e binom(l+e,j)]
             * 4^(e+1) ceil(1+(l+e)/(e+1))^(3(e+1))
             * [sum_(j=0)^e binom(2l+e,j) 2^j].             (1)

Proof of the language count: all length-k mechanical words over ALL slopes and intercepts number at most 4(k+1)^3. The critical slopes are rationals of denominator <=k in [0,1]; between successive critical slopes the integer parts of ja and order of fractional parts of ja, j<=k, are fixed. Varying the intercept across at most k thresholds gives at most k+1 distinct words, invariant throughout that open slope interval; count the critical slopes separately. There are at most (k+1)^2 critical slopes and at most that many intervening intervals. This is the classical finite Sturmian language count at a coarse scale (exact formula known to Lipatov and Mignosi; see Mauduit and Moreira, Acta Arith., https://www.impan.pl/shop/en/publication/transaction/download/product/82471). No novelty claimed for cubic count.

For reference length k<=l+e, choose <=e internal boundaries, at most sum binom(l+e,j) choices. For t<=e+1 pieces of lengths k_i, the product of their cubic bounds is <=4^t(1+k/t)^(3t) by AM-GM, which increases with t (the function t log(1+k/t) is increasing). This proves the middle factor. For a reference string, with d deletions and b substitutions, select d+b distinct original positions and label them by type (<=2^(d+b) choices), and select a insertion positions in the final l-bit string with 2^a choices of inserted bits. Any edit alignment admits this representation. Sum over a+b+d<=e by Vandermonde, bounding k+l by 2l+e, to obtain the last factor. Sum over the at most 2e+1 possible reference lengths. Empty cases satisfy the same bound. Overcounting is harmless.

## 2. Deterministic packing, including arbitrary slopes and phase slips

For H>=2 an integer let V count inputs <=H. Put l=ceil(log2 H)<=n. Discard the at most l-1 starts without a full observed factor. The remaining low starts have distinct parity factors: an equal factor would force 2^l to divide their nonzero difference of absolute value <H. Thus at most P_l(e) have cost <=e. Charge the other low starts at least e+1 each and use the single multiplicity bound:

    (e+1)(V-l+1-P_l(e)) <= l E.                         (2)

For e=floor(p l) and fixed 0<p<1/2, the entropy exponent of (1) is at most

    f(p)=(1+p) H_2(p/(1+p))
         +(2+p) H_2(p/(2+p))+3p+3p log2(2+(1+p)/p),

up to o(1) in log2 P_l(e)/l. It tends to zero as p->0. If V>=c n and H<=n^A for fixed A,c>0, choose p with A f(p)<1. Then P_l(e)=o(n) and liminf E/n>=p c. Here l->infinity since V distinct positive integers <=H implies H>=V. In particular:

    E=o(n) implies # {i:x_i<=n^A}/n ->0 for every fixed A.

This is a strictly more permissive reference model than a single mechanical word with Hamming substitutions. It allows sublinear numbers of switches among arbitrary slopes and intercepts, as well as insertions and deletions; the choice of reference can be made after observing w. A simple phase slip in the executed test changes an alternating reference of length 128 by one insertion and one deletion, with Hamming distance 65 from that same reference. It is not asserted to have distance 65 from every mechanical reference. Large-seed legal lifts of arbitrary finite edited words do not settle the fixed-seed question.

## 3. Charge several congruence observations jointly

For a parity factor f of length l let S_t be its first t odd count and C_t its ordinary affine carry, so 2^t x_t=3^S_t x+Q C_t. For observations x_u=x_v mod m (odd m, 0<=u,v<=l), the equivalent condition on a=x mod m is

    A a+B=0 mod m,
    A=2^u 3^S_v-2^v 3^S_u,
    B=Q(2^u C_v-2^v C_u).

Let g=gcd(A,m). The system is impossible if g does not divide B; otherwise it imposes a single residue modulo d=m/g (d=1 allowed, with no restriction). For a list of observations with possibly overlapping moduli m_j, put M=lcm(m_j). Their joint allowed residues modulo M number

    b(f)=0 if any congruence fails or two reduced residues
         disagree modulo the gcd of their reduced moduli;
         otherwise M/lcm(d_j).

This is the generalized CRT, not a product of marginal probabilities. For arbitrary other allowed trace relations, b(f) can instead be computed by evaluating the affine prefixes for each a mod M. The length-l factor and starting residue together identify a low integer input whenever H<=M 2^l, since their differences are divisible by both M and 2^l. Define V_R as the number of eligible low starts with i+l<=n satisfying the prescribed joint observation. Then

    (e+1)(V_R-sum_(f in B_l(e)) b(f)) <= l E.             (3)

The same proof works for any fixed reference language containing all cost<=e factors. The old factor-conditioned two-endpoint budget is a special case with substitutions and one congruence. All arithmetic restrictions are charged once in b(f); in particular the sum is over distinct factors, not edit scripts. For a catalogue of possible relations, take their union at each f before counting. No assertion that a hypothetical divergent orbit must satisfy a rare relation, or that the special lag in Mixed-height-frequencies.md must be a return. This bound is separate from that asymptotic Fourier estimate.

Explicit counterexample to multiplying marginal costs: f=000, modulus 5, require x_2=x_0 and x_3=x_0 modulo 5. Each individually means x_0=0 mod5, so the joint allowed fraction is 1/5, not 1/25. For example 40,20,10,5 is a legal positive integral path. The same issue occurs with repeated moduli or nested congruences; coprime moduli factor for a FIXED word, not necessarily after averaging over words. The experiment also finds joint fractions strictly smaller than the product.

## 4. Consequence for hypothetical primitive positive integer cycles

This also records and extends the preceding factor_extremal.py observation. For a primitive integer cycle of period n, s odd steps, minimum L, let C=n ln2-s ln3>0, D=2^n-3^s, and F the upper mechanical carry at (n,s). Put tau=C/s. The formula for the indexed mechanical carry gives

    F/D >= 1/[6(exp(tau)-1)].

Indeed its kth term is >=3^(s-1) exp(k tau)/2; sum the geometric series. The cycle correction product and AM-GM give exp(tau)-1 <= O/(3s), where O is the sum of reciprocals of odd states. The reciprocal telescope gives 4O<=3R, R=sum of reciprocals of all states. Consequently

    L/(F/D) <= 2 L O/s <= 3 L R/(2s)
             <= 3 [V(KL)/n + 1/K],                    (4)

for every integer K>=1, using s>=n/2 and V(KL)=# states <=KL. This proof does not need near-resonance of C or weighted phase equidistribution. The classical extremum F/D is credited in Mechanical-factor-budgets.md.

Lagarias, Ternary expansions of powers of 2, JLMS 79 (2009), Lemma 2.2(i), eq. (2.4), DOI 10.1112/jlms/jdn080, gives C>=(ln3)/1200*n^(-13.3) from Rhin. On a positive integer cycle C<=s/(3L), hence L<=400*n^14.3/ln3. For fixed K, KL<=n^15 eventually. In (2) use p=1/1024; f(p)<62p by H_2(t)<=t(log2(1/t)+1/ln2), ln2>2/3, log2((1+p)/p)<11, log2((2+p)/p)<12 and log2(2+(1+p)/p)<11. Thus 15 f(p)<1. For any unbounded hypothetical family, applying (2) to a marked period (pay l-1 wrapping starts) and then (4) gives

    limsup L/(F/D) <= 3072 limsup E/n.

Take K fixed first and then let K tend to infinity. In particular a sublinear edit-and-boundary budget forces L/(F/D)->0, extending the prior Hamming-only result. Conversely a family whose minimum is at least a fixed fraction eta>0 of the mechanical extremum has liminf E/n>=eta/3072, since the same bounds hold along any subsequence. The numerical constant is conservative and asymptotic; no exclusion of arbitrary periods or forced near-extremality. No assertion about the actual existence of any nontrivial integer cycle.

## 5. Executed checks, scope and next step

Reproduce with:

    node experiments/edit_factor_budget.js > /tmp/edit_factor_budget.json
    diff -u experiments/edit_factor_budget_results.json /tmp/edit_factor_budget.json

The exact script was executed in a JavaScript runtime before committing the same function source and output. Enumerated the universal mechanical language through length 10 (136 words at length 10), and the edit-and-cut languages through length 8 at costs 0,1,2. Checked 2,520 joint CRT systems against direct residue enumeration, with 206 greater and 733 smaller than the product of marginal fractions. Tested 160 dyadically lifted legal prefixes with arbitrary mechanical slopes, insertions, deletions and substitutions; replayed 1,496 small-seed open cases. Checked 522,211 factor windows (325,722 cheap), 4,488 joint budget inequalities, 1,061 eligible starts. All assertions passed. IMPORTANT: none of those 4,488 budget inequalities had V_R greater than the exact language capacity. These finite examples test the coding and charge but provide no empirical evidence for a nonvacuous asymptotic bound. The sampling generator is deterministic, not a statistical independence experiment. The earlier factor_extremal_results.json (3,203 primitive words) was read but not rerun in this iteration. The new proof uses only the classical language count, parity coding, elementary CRT, entropy and the stated external two-log bound for the cycle corollary. Novelty unestablished.

Actual CI log at 84246a7 (run 49538638654, job 152521575772) re-read: 1,063 build jobs, 1,005 declarations within propext, Classical.choice, Quot.sound, lint skipped. Starting head f09e012 had no push run and no Lean/workflow differences versus that checkpoint. Local lean/lake unavailable; git ls-remote failed DNS. No new Lean verification. The prior critical-dimension and complementary-product manuscript sections are not modified. New manuscript section is a paper proof; no compilation claimed.

Next: find a forced joint relation or a provably low edit-and-boundary reference on long histories from one fixed seed. The full mixed-frequency argument remains a separate, ineffective estimate. Neither low-visit density nor low reference complexity is forced by the present theorem; neither scalar problem is solved.
