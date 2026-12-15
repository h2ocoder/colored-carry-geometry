# Mechanical factor budgets and a uniform extremal deficit

15 December 2026. Paper proofs, verified finite arithmetic and one standard irrationality-measure input. Strengthens [Open-mechanical-packing.md](Open-mechanical-packing.md) and [Mechanical-extremum-stability.md](Mechanical-extremum-stability.md), independently of the selected-lag argument. Applies to arbitrary even runs. Neither general scalar question is resolved.

## 1. Factor-capacity lemma (open paths)

Let x_0,...,x_(n-1) be distinct positive integer states on the shortened Collatz map, w their n parity bits. Let v be any length-n factor of a mechanical binary word, e.g. v_i=floor((i+1)a/b+theta)-floor(ia/b+theta) with 0<=a/b<=1. The slope, intercept and denominator can vary with n, need not match the observed odd count, and need not be chosen in advance. Write r=d_H(w,v). Let V count inputs <=H for an integer H>=2. Put l=ceil(log2 H), and suppose l<=n.

All low starts with i+l<=n have pairwise different length-l parity factors: if two factors agreed, the common affine formula would imply 2^l divides their nonzero integer difference; its absolute value is <H<=2^l. At most l-1 low starts lie too near the end. This is the usual parity-cylinder argument, used on actual states rather than on formal periodic closures.

A mechanical word has at most l+1 different length-l factors. Indeed all l-bit words obtained by varying the phase u in [0,1) are determined by floor(u+j a/b) for j=1,...,l. The at most l interior discontinuities partition the phase interval into at most l+1 half-open cells. This works for noncoprime rational slopes as well as irrational slopes and constant words, with the upper-mechanical convention handled by its corresponding intercept or one-sided limits.

For any integer 0<=e<=l, at most

    P_l(e)=(l+1) sum_(k=0)^e binom(l,k)

possible actual parity factors lie within Hamming distance e of some reference factor. Each such word occurs at most once among the eligible low starts. Every other eligible low start charges at least e+1 actual mismatch positions in its length-l factor. A mismatch is in at most l such factors. Hence

    (e+1) [V-l+1-P_l(e)] <= l r.                     (1)

This is a union bound and an exact single multiplicity charge. It makes no independence assumption and requires neither a common lower floor nor even the one selected nearly invariant lag. For an arbitrary reference word, replace l+1 by its actual length-l factor complexity (using only nonwrapping factors). The proof does not require a mechanical reference beyond that complexity bound.

If V>=c n and H<=n^A for constants c,A>0 and n tends to infinity, choose any fixed 0<p<=1/2 with A H_2(p)<1, where H_2 is binary entropy. Use e=floor(p l), P_l(e)<=(l+1)2^(l H_2(p))=o(n). This gives

    r >= p V-o(n),  liminf r/n>=p c.                (2)

In particular **positive-density polynomially low visits force a LINEAR Hamming distance from EVERY mechanical reference**, including references selected after seeing the trajectory. Conversely, r=o(n) forces the proportion of visits below every fixed polynomial to tend to zero. This improves the previous Omega(n/log n) and o(n/log n) scales, not just their constants. No theorem yet forces polynomially low visits on a divergent orbit.

The same reasoning in (1) applies to a cyclic primitive rational word below, or to an open word with any positive odd common denominator Q using its distinct integer numerator states. It also applies to selected starts whose numerator range width is <2^l, without an absolute height cap. For general reference families a subexponential bound on factor complexity at these logarithmic lengths suffices for (2). One must not infer such a bound just because a trajectory can be simulated by a short program.

For fixed starting seed, the subcritical-reference prefix-height inequality in Open-mechanical-packing.md gives x_i^2<=9 x_0^2 3^(2 max(0,b_i))(n+1), where b_i is actual minus reference prefix count. Thus r=o(n) for subcritical mechanical references forces the fraction of indices with b_i<=B log n to tend to zero for each fixed B>0. The excess must grow faster than log n in density; this is not itself a contradiction.

## 2. A linear indexed displacement bound for hypothetical cycles

Let w be a primitive positive-clock word of length n with s ones, D=2^n-3^s>0, G=gcd(H_i,D) independent of the rotation, Q=D/G, and delta=D/2^n. Each rotated carry H_i is distinct and its normalized integer numerator y_i=H_i/G obeys 2y_(i+1)=3^w_i y_i+Q w_i. Thus the same parity-factor difference divisibility holds, since Q is odd. Cyclic length-l factors are allowed even when l>n: actual numerator trajectories extend periodically. Distinct start states still give distinct factors in a range of width <2^l.

Use the centered-minimum alignment and upper mechanical reference in Mechanical-extremum-stability.md. Let j_k<=t_k=floor(kn/s) be the actual and reference indexed odd positions, respectively, m=#{k:j_k<t_k}, r=d_H(w,v)<=2m. The s-m unmoved indexed odd starts are anchors, each with H_i<=s*2^n. In particular y_i<=sQ/delta at every anchor. Choose l=bitlength(floor(sQ/delta)), or any smaller positive length with the actual anchor numerator range width <2^l. The full anchor set is eligible because the word is cyclic. The proof of (1), with no end correction and only these anchors, gives

    (e+1) [s-m-P_l(e)] <= l r <= 2l m.              (3)

This uses ALL low-anchor factors and does not select a lag. It is valid for all primitive positive-clock words including those of nontrivial rational denominator. There is no global discrepancy-width hypothesis.

For the asymptotic bound we use the published inequality of Lagarias, *Ternary expansions of powers of 2*, JLMS 79 (2009), 562--588, Lemma 2.2(i), eq. (2.4), https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135390/jlms0562.pdf?sequence=1 . For any integers p, q>=1 it gives |log_3 2-p/q| >= 1/(1200 q^14.3), based on Rhin. Thus C=n ln2-s ln3 >= (ln3)/1200*n^(-13.3) and delta=1-exp(-C) >= (ln3)/2400*n^(-13.3) (use 1-e^-C>=min(C/2,1/2)). When Q=1 we have l<=14.3 log2 n+O(1). Take p=1/128, e=floor(p l). The elementary entropy estimate H_2(p)<p(7+3/2) (ln2>2/3) gives 14.3 H_2(p)<1, so P_l(e)=o(n). Since s>=n/2 for any positive integer cycle, (3) proves

    liminf m/s >= p/(2+p) = 1/257.                  (4)

This is an unconditional LINEAR indexed-displacement lower bound on any hypothetical unbounded family of primitive positive integer cycles, improving the previous Omega(n/log n) theorem. It is not a linear Hamming-distance bound when m can be large: moving a single one far to the left may displace most indexed positions. More precisely (3) implies r>=p(s-m)-o(n) for Q=1. If m<=s/2, the Hamming distance is also linear. For near-resonant clocks with delta<=1/2, combine (4) with the previous weighted mechanical deficit m/(8s) to obtain a constant relative gap of at least 1/2056 asymptotically.

More generally if s/n stays bounded below and Q<=n^A for fixed A>=0, l<= (14.3+A) log2 n+O(1). Choose p>0 sufficiently small to repeat the same inference. Therefore any family with m=o(n) and s/n bounded below must have Q growing faster than EVERY polynomial of n. This strengthens the earlier exponential-denominator statement for fixed m in the complementary regime where m itself grows (no exponential rate asserted here). For specified small m the earlier anchor agreement bound can still be sharper.

## 3. The mechanical extremum has a uniform weighted asymptotic

Let F be the carry of the upper mechanical word of clock (n,s). Its rational closed minimum extremum F/D is classical (Halbeisen--Hungerbuhler, *Optimal bounds for the length of rational Collatz cycles*, Acta Arith. 78 (1997), 227--239, https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf), not claimed new here. Let tau=C/s>0, alpha=n/s, and f(u)=2^(-u), 0<=u<1. The exact identity from the indexed odd positions is

    F/D = (1/3) sum_(k=0)^(s-1) exp(k tau) f({k alpha})/(exp(C)-1)
        = W_f/[3 (exp(tau)-1)],

where W_f is the average of f with positive geometric weights exp(k tau). This identity is valid no matter how large or small total closing log gap C becomes.

Suppose s tends to infinity, tau tends to zero (thus alpha tends to log_2 3). We show W_f -> integral_0^1 f=1/(2 ln2), even if total C=s*tau tends to infinity. Fix any coprime p,q approximating log_2 3, with q>=1. Every suffix of M terms of the sequence {k alpha} has circular discrepancy <=d_q+q/M, with d_q=2/q+2q|alpha-p/q|: partition the suffix into consecutive q-blocks, compare each to a translated uniform q-point grid, and count a possible remaining partial block. Now for any nondecreasing positive weights w_0,...,w_(s-1), write the weighted sum of an arc indicator as w_0 times the full count plus sum_j(w_j-w_(j-1)) times its suffix count. The coefficients are nonnegative, the sum of the weighted suffix lengths is the total weight W, and the sum of the coefficients is w_(s-1). Therefore weighted discrepancy is at most

    d_q+q w_(s-1)/W.

For geometric weights the last fraction is (1-exp(-tau))/(1-exp(-C))<=tau+1/s. For fixed q this converges to zero, apart from d_q tending to 2/q+2q|log_2 3-p/q|. Take arbitrarily good continued fraction denominators q to conclude weighted discrepancy tends to zero. Integrating the monotone function f by its layer-cake expression gives the claimed weighted average convergence. No assumption of coprime observed clocks or of C->0 is used.

On any hypothetical family of distinct primitive positive integer cycles with n unbounded, their minima L tend to infinity (different cycles cannot overlap; finitely many have minimum <=any fixed bound). The cycle correction product gives tau<=1/(3L), hence s/n->log_3 2 and s->infinity. The weighted asymptotic therefore gives

    (C/n) (F/D) -> 1/(6 ln3).                       (5)

## 4. A uniform constant relative deficit below the mechanical extremum

We combine (5) with the previous shell packing and phase budget. This eliminates the need for a near-resonance (C bounded or small) assumption in a fixed relative extremal gap.

First C<=s/(3L) together with the cited irrationality bound gives L<=400 n^14.3/ln3. Invoke the finite common-floor shell capacity lemma in Shell-excursion-packing.md at m_shell=bitlength(2L) (all cycle states >=L and L->infinity). Set e=floor(p_s*m_shell) for p_s=1/140. Its capacity A_m(e) is O(m_shell 2^(m_shell(H_2(p_s)+p_s))). Here log2(140)<29/4, 1/ln2<3/2, hence H_2(p_s)+p_s<(29/4+3/2+1)/140=9.75/140, and 14.3 times this is strictly below one. Thus A_m(e)=o(n). The cyclic endpoint-charge inequality from that note, applied with H_hi=# inputs >3L, yields

    liminf h := liminf H_hi/n >= p_s/(1+p_s)=1/141.       (6)

Next refine the existing reciprocal envelope in Phase-reciprocal-budget.md slightly. Write theta_i={log_3(x_i/L)}, f_i=3^(-theta_i), D_n the circular discrepancy. The total envelope average is <=2/(3 ln3)+(2/3)D_n. At every selected high input x_i>3L we have L/x_i<=f_i/3, so the loss is at least (2/3)f_i. For ANY selected fraction h of inputs, the average of f_i restricted to those inputs (dividing still by n) is at least

    integral_(1-h)^1 3^(-u) du - (2/3) D_n
      = (3^h-1)/(3 ln3) - (2/3)D_n.

Indeed the number selected with theta_i<=u is at least n*max(0,u+h-1-D_n), by applying discrepancy to the complementary arc; use the layer cake and the fact that replacing max(0,u+h-1) by this lower bound loses at most D_n at each u. Endpoint conventions are removed by arbitrarily small arc enlargements. This is a quantile bound, not an assumption that high visits have independent phases.

The reciprocal telescope on a cycle gives C<=R/4 where R=sum 1/x_i. Combining with the envelope and quantile penalty gives

    L C/n <= 1/(6 ln3) - (3^h-1)/(18 ln3) + (5/18) D_n.

By the earlier deterministic phase theorem D_n->0 uniformly on distinct positive integer cycles; it uses no stochastic parity. Divide by (5) and use (6):

    limsup L/(F/D) <= 1 - (3^(1/141)-1)/3
                      = approximately 0.9973926634.    (7)

Thus a hypothetical unbounded family of primitive positive integer cycles has minima asymptotically at least about 0.2607 percent below the classical mechanical extremum, uniformly WITHOUT any near-resonance assumption. This is a strict relative separation, not a period exclusion, and the constant is conservative. Asymptotic statements do not supply an explicit usable finite cutoff here. No claim that this improves every published cycle-minimum estimate or that every cycle lies near the forbidden extremal region.

## 5. Exact tests, literature, limitations

The parity-residue permutation and mechanical factor complexity are classical (Lagarias 1985; mechanical words/Sturmian language). The use of Hamming balls and charging is elementary. Existing manuscript references and the concurrent Open-mechanical-packing.md give context including the related critical Sturmian finite-error preprint at https://rstation.ai/problems/collatz/papers/84. No claim of priority or that the results solve Collatz.

Reproduce:

    python3 experiments/mechanical_factor_budget.py > reproduced.json
    diff -u experiments/mechanical_factor_budget_results.json reproduced.json

Executed exactly 13,674 primitive positive-clock words, 292,433 rotated carries, 49,143 anchors, 103,175 actual cyclic budget tests and 27,348 reference-factor tests through n=2048. Of 37,592 conditional Q=1 budget tests, 3,960 words fail the combined factor-uniqueness/budget certificate, including 158 with a direct budget inequality violation; these are not additional-exclusion counts. Independently 13,782 open path/reference/height cases with 793,162 input states, 352,988 eligible low starts and 41,966 budget tests through length 1024, including dyadically lifted parity prefixes. The 500 rational weighted-discrepancy checks included 445 nonvacuous bounds; largest length 700. All assertions passed. Starting branch comparison against 4943c31 showed no Lean/workflow differences, actual CI run 49475010441/job 152304345954 confirmed 1,062 build jobs and 986 declarations in the axiom audit. Local lean/lake unavailable, manuscript source not compiled. The cyclic script checks actual numerator range and cap lengths, plus conditional Q=1 certificates computed without assuming Q=1. Conditional exclusion counts may overlap earlier certificates and are not distinct necklaces. The weighted tests check the general weighted grid estimate, not the asymptotic limit or the external irrationality measure. No actual nontrivial integer cycle or divergent trajectory is assumed. New arguments are paper proofs, not kernel verified. The next barrier is to force polynomially low visits, or independently limit growth of reference defects on an individual fixed-seed trajectory. A constant gap below a rational extremum also does not establish a contradiction with lower bounds for integer-cycle minima.
