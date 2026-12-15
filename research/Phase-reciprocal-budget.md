# A deterministic logarithmic phase and reciprocal budget

15 December 2026. Elementary paper proof for individual scalar trajectories, continuing [Two-sided-shell-packing.md](Two-sided-shell-packing.md). No random parity assumption, no polynomial low-visit hypothesis, no restriction on even runs. Both scalar problems remain open. The phase result is closely related to Benford's law; novelty is unestablished.

## 1. One phase, one correction budget

Use the shortened positive map T. Write x_0,...,x_N for a legal segment and a_i for the parity of x_i. Define p=log_3 2, and

    c_i=a_i log(1+1/(3 x_i)), C=sum_(i=0)^(N-1)c_i,

where log is natural. For rational cycles with odd denominator use parity of the reduced numerator (equivalently parity of the numerator over any fixed odd common denominator). The same algebra applies. For every positive L define the circle phase theta_i={log_3(x_i/L)}. Then

    theta_(i+1) = theta_i - p + c_i/log 3 (mod 1).

Both branches have the same rotation modulo one; a_i contributes only an integer. The sign of the correction is nonnegative. For coprime integers a,q, q>=1, a block of q states starting at t is at circular distance <=epsilon_t from a shifted q-point uniform grid, with

    epsilon_t=q |p-a/q| + sum_(i=t)^(t+q-2)c_i/log 3.

This is pointwise, not a coupling to a random walk. For any half-open circular arc I of length |I|, the count of these q states inside I is at most q(|I|+2 epsilon_t)+2 by enlarging the arc and counting the grid points. If the enlargement covers the circle the bound still holds. Applying the same inequality to the complement gives the lower count. Define the circular discrepancy D_N=sup_I |#{0<=i<N:theta_i in I}/N-|I||.

For an open segment partition its N input states into disjoint q-blocks and a remainder of <q states. The correction sums in the full blocks use disjoint time edges. Thus for every q,

    D_N <= 2/q + 2q |p-a/q| + 2q C/(N log 3) + q/N.       (1)

This also holds (vacuously) if q>N. For an exact cycle, use all N cyclically shifted q-blocks, allowing q>N and counting their occurrences on the periodic extension. Every state is observed exactly q times and every step correction exactly q-1 times. Divide by this multiplicity, not by an independent observation count. The cyclic bound is

    D_N <= 2/q + 2q |p-a/q| + 2q C/(N log 3).              (2)

The bound is independent of the chosen common phase origin L. The finite discrepancy is not claimed to be small for every short segment.

## 2. Uniform asymptotic law for distinct integer visits

If the N inputs are distinct positive integers then

    C <= (1/3) sum_(i:a_i=1) 1/x_i <= (1+log N)/3.

The last inequality uses distinctness, not a hypothesis on the growth rate. By irrationality of log_3 2, infinitely many coprime a,q satisfy |p-a/q|<1/q^2 (continued fractions). Fix such q, take N to infinity in (1), and then let q increase. We get D_N=o(1), uniformly over all distinct positive integer segments of length N and over the phase origin L. This proves base-3 Benford behavior along any hypothetical nonrepeating positive integer orbit, including one from a fixed small seed. In particular, for any 1<c<3 and any L>0, possibly depending on the segment, at most

    N (log_3 c + o(1))

inputs belong to [L,cL]. The closed endpoints cause no issue by taking arcs arbitrarily slightly larger. The same bound holds for the union over all integral k of bands [3^k L,c*3^k L]. This is a single common phase observation across scales; the bands are disjoint for c<3. It does NOT bound occupation of [L,3L] by a constant <1, nor does it imply parity independence or descent.

For background see Lagarias and Soundararajan, *Benford's Law for the 3x+1 Function*, J. London Math. Soc. 74 (2006), 289--303, https://doi.org/10.1112/S0024610706023131 (abstract: most initial values approximately satisfy the finite Benford law). The base-3 common rotation and elementary continued-fraction discrepancy argument here are special to that base and should not be asserted novel without a fuller review. Prior Collatz reciprocal cycle bounds include Simons and de Weger (2005) and Hercher, *There are no Collatz m-Cycles with m <= 91*, JIS 26 (2023), article 23.3.5, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html; the journal lists a corrigendum dated June 14, 2026. No numerical cycle-length or minimum premise from those papers is needed below.

## 3. A phase-weighted reciprocal budget

Now assume x_i>=L>0 for 0<=i<N (not necessarily for the terminal x_N). Let H=#{i:x_i>=3L}, R=sum_i 1/x_i, O=sum_(i:a_i=1)1/x_i, and B=1/x_N-1/x_0. Put k_i=floor(log_3(x_i/L))>=0, so

    L/x_i = 3^(-k_i) 3^(-theta_i).

The envelope F_i=3^(-theta_i) lies in (1/3,1]. If k_i>=1, then F_i-L/x_i >= (2/3)F_i > 2/9; otherwise equality holds between F_i and L/x_i. Hence

    L R <= sum_i F_i - 2H/9.

The layer-cake formula F_i=1/3+integral_(theta_i)^1 (log 3)3^(-u) du and the arc discrepancy bound give

    (1/N)sum_i F_i <= 2/(3 log 3) + (2/3)D_N,
    L R/N <= 2/(3 log 3) + (2/3)D_N - 2H/(9N).            (3)

The second inequality is a single weighted sum; no separate overlapping shell estimates are multiplied. The penalty is valid for all higher layers at once.

There is a useful signed reciprocal telescope. An even step changes 1/x by +1/x, while an odd step changes it by

    -(x+1)/(x(3x+1)) = -1/(3x)-2/(3x(3x+1)).

Consequently B=R-(4/3)O-sum_odd 2/(3x_i(3x_i+1)). In particular O<=(3/4)(R-B), and C<=O/3. Combining with (3) proves

    L C/N <= 1/(6 log 3) + D_N/6 - H/(18N) - L B/(4N).    (4)

This is valid for any finite legal positive segment, integer or odd-denominator rational, including a repeated state. The boundary term cannot be dropped on an arbitrary open segment. For a cycle B=0, C=N log 2-s log 3>0 with s its odd count. Thus

    L (log 2-(s/N)log 3) + H/(18N)
       <= 1/(6 log 3) + D_N/6.                            (5)

This converts multiscale dispersion into a penalty on the available positive correction, not a directional sign of the total log height displacement. For integer cycles also use R<=sum_(j=0)^(N-1)1/(L+j) if L is the integer minimum; that distinctness bound can be stronger in some regimes, so do not replace it unconditionally.

An explicit conservative numerical version for any positive cycle with L>=2^40 is

    L (log 2-(s/N)log 3) + H/(18N) < 0.15176.              (6)

Indeed use a=79335, q=125743; exact rational logarithm enclosures in the script certify |p-a/q|<1/q^2 and gcd(a,q)=1. C/N<=1/(3L), log 3>1 and (2) give D_N<4/q+2q/(3L)<36/10^6 at L>=2^40. The script also certifies 2/(3 log 3)<607/1000, so the right side of (5) is <607/4000+6/10^6<0.15176. For numerical comparison the unweighted per-odd-input bound would only give L C/N<=s/(3N), approximately 0.21031 when s/N is close to p. This is not a comparison to all known sharper cycle bounds, and is not a new lower bound on period or an exclusion of a cycle. One can combine (5) with independently proved excursion-density or logarithmic-form bounds, with their hypotheses and corrections checked.

## 4. A real obstruction to getting integrality from these phase laws

Positive rational periodic points give a controlled family of counterexamples to any proposed proof using only the phase and reciprocal budgets above. For coprime a,q with 0<a<q and a/q<p, take the mechanical word

    w_j=floor((j+1)a/q)-floor(j a/q), 0<=j<q.

Its rational periodic point is H_w/(2^q-3^a), where H_w is the ordinary affine carry, positive. By the standard parity-cylinder certificate the periodic orbit is legal in the odd-denominator rationals; equivalently the numerator recurrence uses the odd denominator instead of 1 in the odd branch. The word is primitive since gcd(a,q)=1. Its cyclic factors of length j have count differing from ja/q by less than one (use the periodic extension of the floor formula).

Let L and U be the smallest and largest states of the orbit, C=q log 2-a log 3. Starting at the minimum, every prefix log-height ratio is

    (s_j-ja/q) log 3 - (j/q) C + C_j,

where 0<=C_j<=C. Therefore U/L<3 exp(C). The minimum is odd because an even step halves and an odd step increases a positive rational. In particular C>=log(1+1/(3L)), so L>=1/[3(exp(C)-1)]. Choosing convergents from below gives C->0 and L->infinity. Hence the real phase and reciprocal constraints permit positive primitive rational cycles at arbitrarily large minima, with range ratio at most 3+o(1). This does not claim an infinite family of integer cycles. In fact the two explicit rational examples checked here have nontrivial reduced denominators: periods 65 and 485, minima with integer parts 867 and 72058, reduced denominator bit lengths 59 and 476, range ratios <2.951 and <2.994. They are actual rational cycles, not positive integer cycles. Their integrality failure is precisely the remaining kind of obstruction that prime cancellation must explain. The real family argument alone does not establish nonintegrality for every convergent; the separate unit-swap proof in section 5 does. Do not use these examples to falsify a theorem relying on distinct positive integers or a specific integer divisibility condition.


## 5. Exact integrality obstruction for the mechanical family (known theorem, independent proof)

The mechanical counterfamily in section 4 satisfies an exact prime obstruction: every primitive nonconstant cyclic balanced binary word has full reduced closing denominator. This is an independent unit-swap proof of a known class exclusion, not a new Collatz class exclusion. Related prior art: Halbeisen and Hungerbühler, *Optimal bounds for the length of rational Collatz cycles*, Acta Arith. 78 (1997), 227--239, https://doi.org/10.4064/aa-78-3-227-239 ; Kevin Knight, *Collatz high cycles do not exist*, Discrete Math. 349 (2026), article 114812, https://doi.org/10.1016/j.disc.2025.114812 ; Reutenauer, *From Christoffel Words to Markoff Numbers*, ch. 15 (2018), https://doi.org/10.1093/oso/9780198827542.003.0016 . The November 2026 online manuscript at https://rstation.ai/problems/collatz/papers/4/v1 also explicitly discusses full coprimality and single-transposition exclusions. These related statements were found in the literature search; no third-party Lean audit or full-paper comparison is claimed.

**Classification.** For a cyclic balanced binary word of length n and s ones, every cyclic factor of length j has count floor(js/n) or ceil(js/n): the average over starts is js/n and all counts differ by at most one. If d=gcd(s,n)>1, length n/d factors all have the same count; adjacent factor differences give period n/d, so a primitive word has gcd(s,n)=1. For 0<s<n and gcd=1, let S_j be the prefix count and b_j=n S_j-sj for 0<=j<n. These integers have distinct residues mod n and differ pairwise by less than n, so they fill n consecutive integers. Writing M=max b_j, one gets 0<=M<n and S_j=floor((sj+M)/n). Thus the primitive word is a mechanical word of intercept M/n. The intercept words

    w_j(i)=floor(((j+1)s+i)/n)-floor((js+i)/n), 0<=i<n

are all rotations of the intercept-zero word, by invertibility of s mod n. For i=0,...,n-2, increasing i by one changes the floor of (js+i)/n at exactly one index 1<=j<n and leaves the floors at 0,n unchanged. Hence the two successive words differ by one adjacent swap 01 <-> 10.

**Unit swap.** Write D=2^n-3^s (signed) and H(w) for the ordinary carry. Moving first bit b to the end produces w' with 2H(w')=3^b H(w)+bD, so gcd(H,|D|) is constant across rotations since gcd(D,6)=1. Swapping 01 with 10 at positions j,j+1 changes H by exactly +/-2^j 3^k, where k is the number of later odd bits. For two adjacent-intercept rotations the common gcd divides this unit and D, so is one. This proves

    gcd(H(w), |2^n-3^s|)=1

for every primitive nonconstant cyclic balanced word, without any real-height or transcendence estimate. A positive integer cycle needs D>0 and full cancellation, hence D=1. For n>=3 this would give 3^s=7 mod 8, impossible. The only nonconstant possibility n=2,s=1 is the trivial 1,2 cycle. A primitive integer state cycle has primitive parity word: a repeated parity block would give an iterate of one real affine map with positive slope not equal to one, which can return only at its fixed point. Constant words give no positive cycle. Thus cyclic balance is completely excluded for nontrivial primitive integer cycles.

This identifies the denominator obstruction for ALL members of the rational mechanical family of section 4 except the trivial cycle, not just the two sampled examples. There is also a strict range sharpening: for a convergent a/q<p, C<log(3)/q and each cyclic factor count excess is <=1-1/q, so log(U/L)<log 3. These rational cycles have unbounded minima yet stay within a factor strictly less than three. The phase budget alone cannot distinguish them from integers; the unit-swap denominator argument can. The challenge is to quantify prime cancellation in genuinely unbalanced words without assuming their rotations can be reduced to one unit swap.

Executed the separate exact test:

    node experiments/mechanical_denominator.js > reproduced-mechanical.json
    diff -u experiments/mechanical_denominator_results.json reproduced-mechanical.json

All 1965 coprime clock pairs through n=80, 105388 intercept rotations, 103423 adjacent-swap unit identities passed; 1242 positive clock pairs had exactly one denominator-one case. Exhaustive nonconstant words through n=12 yielded 8030 primitive words, 450 cyclic balanced words, of which 374 primitive and 76 nonprimitive; all classification and denominator assertions passed. These are finite checks; the short proof above handles arbitrary n. Neither proof nor tests have been added to Lean.

## 6. Executed tests and next target

Run from the repository root:

    node experiments/phase_reciprocal_budget.js > reproduced.json
    diff -u experiments/phase_reciprocal_budget_results.json reproduced.json

The exact BigInt function was executed before commit, certifying eight coprime rational approximants to p, using an 80-term rationally enclosed atanh series for log 2 and log 3 (no floating-point logarithms). It replayed 1117 segments (including two rational cycles), 91724 legal input states, largest length 512, tested 428400 half-open circular arcs on the 16-bin phase grid, 1785 combined discrepancy/envelope/reciprocal-budget instances, 1117 reciprocal telescopes as inequalities, and 1115 positive high-shell penalty inequalities. Phase bin membership uses powers of integers, and sums of reciprocals use outward rounded 120-bit fixed-point bounds. The separate numerical comparison for (6) was executed exactly. No assertion failures in the executed experiment. The test uses the open-segment discrepancy bound even for the rational cycles, not the sharper cyclic bound (2); not all finite bounds are nonvacuous. No simulation establishes the asymptotic result or any actual divergent orbit. This is a paper proof with finite checks, not kernel verification.

CI starting checkpoint 4943c31 (run 49475010441 job 152304345954) was re-read: 1062 build jobs, 986 audited declarations in the standard allowlist, lint skipped. Head 17000a03 has no push run and no Lean/workflow changes from the checkpoint. Local lean/lake unavailable. No new Lean files; manuscript updated without compilation. Both general scalar problems remain open.

Next: extend the exact unit-swap obstruction from cyclic balance to controlled nonbalanced defects, using the prime-cancellation machinery and testing genuinely unbalanced words. The phase bound holds on individual trajectories but contains no denominator information. No theorem forces balanced or near-balanced words on a candidate integer orbit. Do not infer contraction from phase uniformity alone; uniform phase holds for the rational counterfamilies too.
