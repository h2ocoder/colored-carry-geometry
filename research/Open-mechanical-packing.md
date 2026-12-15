# Mechanical reference packing on actual open trajectories

15 December 2026. Elementary paper proof and exact finite checks. Unlike the earlier periodic denominator bounds, this uses actual integer states, no rational closure, no common floor, no odd-density assumption on the observed word, and no probabilistic independence. Both scalar problems remain open.

## 1. Packing many low visits at a nearly invariant lag

Let x_0,...,x_(n-1) be distinct positive integer states on one shortened Collatz path, w its n parity bits. A primitive positive cycle is allowed, but we use only the observed linear word. Let v be any rotation of the upper mechanical word of length n and count s, 0<s<n, and let r be the Hamming distance between w and v. The count s need not equal the actual odd count. Set A={i:x_i<=H}, V=|A|, H an integer, V>=4. Let k=ceil(2n/V)-1<n, L=ceil(log_2 H).

**Theorem.** V^2 <= 2n(2r+2k+2)L.

Proof. Write g=gcd(s,n). The sorted multiset of residues sj mod n has g copies of each multiple of g, so its index-j value (zero-based) is g floor(j/g)<=j. Choose k+1 distinct translations t_0,...,t_k from its first k+1 entries. The mechanical bit is an interval indicator on the n-point circle of phases (s i mod n), with a shifted boundary for rotations. For any difference d=t_b-t_a mod n, the two residues differ by a signed number h with |h|<=k and g dividing h. Each of the two boundary strips contains at most |h|/g phase values, each repeated g times; hence the reference mismatch count R_d<=2k. This holds also at noncoprime clocks and if strips overlap.

For each i mod n let c_i count the translated low sets A-t_a containing i. Then sum c_i=(k+1)V. Summing binom(c_i,2) gives the sum of pairwise intersections, which by Cauchy is at least ((k+1)^2 V^2/n-(k+1)V)/2. Some pair therefore gives a nonzero lag d with B=|A intersect (A-d)| >= ((k+1)V^2/n-V)/k >= V^2/(2n), by (k+1)V>=2n. No independence used; this selects a single comparison, not a product over all shifts.

By Hamming triangle inequality M_d=#{i:w_i!=w_(i+d mod n)}<=2r+R_d<=2r+2k. Put ell=floor((B-1)/(M_d+2)). At most ell*M_d cyclic starts contain a mismatch in the next ell comparisons. At most 2ell starts cross either end of the observed linear word. Thus fewer than B starts are forbidden; one pair i,j=(i+d mod n) in A agrees for ell actual steps, with neither word wrapping. Both x_i,x_j are positive distinct integers <=H. The common affine formula implies 2^ell divides their nonzero difference, so 2^ell <= |x_i-x_j| < H. This includes ell=0. Therefore ell<=L-1, B<=(M_d+2)L and the theorem follows. The proof uses actual integral differences and the standard parity coding, not divisibility of a formal periodic closure.

## 2. Consequences and a prefix-height refinement

For V>=4 put rho=V/n. The theorem implies rho^2 <= [4(r+1)+8/rho] L/n, since k+1<=2/rho+1. Consequently
    rho <= max(sqrt(8(r+1)L/n), (16L/n)^(1/3)).
For V<4 use rho<=3/n. This is an explicit bound on the low-visit fraction, uniform in the slope and intercept of the rational mechanical reference.

If a positive fraction of distinct states has height <=n^A for any fixed A>0, then the Hamming distance from EVERY length-n rational mechanical reference of the above form is Omega(n/log n). Conversely if r=o(n/log n), the fraction of visits at height <=n^A tends to zero for every fixed A. The selected lag can be of order n; this is not a statement about every lag or about positive mismatch density for arbitrary words.

For subcritical reference clocks 3^s<=2^n, write S_i,V_i for the actual and reference prefix counts and b_i=S_i-V_i. At any i, V_i<=i*s/n+1 and
    x_i = x_0 (3^S_i/2^i) product_(j<i,w_j=1)(1+1/(3x_j)).
The squared correction product is at most n+1: for x>=1, (1+1/(3x))^2<=1+1/x, and the distinct positive inputs give product(1+1/x_j)<=product_(j=1)^n(1+1/j)=n+1. Thus
    x_i^2 <= 9 x_0^2 3^(2 max(0,b_i)) (n+1).
With fixed seed and B=O(log n), every visit with b_i<=B has polynomial height; the first theorem shows that if r=o(n/log n), the proportion of such visits tends to zero. Equivalently sparse substitution errors, if possible, must sustain large positive accumulated offsets on almost all positions. Taking B=r gives the weaker Omega(sqrt n) distance bound for fixed seeds from these rational subcritical references (if r=o(sqrt n), all states satisfy log H=O(r+log n) and the packing theorem contradicts V=n). This last scale is not new in the broader Sturmian literature: rStation preprint 84 gives an explicit finite-error bound for irrational critical factors, even without distinctness, https://rstation.ai/problems/collatz/papers/84 ; Houze, 26 October 2026, studies exact critical exit bounds, https://papers.ssrn.com/sol3/Delivery.cfm?abstractid=7671945 . Novelty of the scattered-visit rational-reference inequality is unestablished; the prior irrational-language result is stronger in other respects. No claim that an arbitrary trajectory is close to a mechanical reference.

## 3. Exact experiment and failed shortcut

    python3 experiments/mechanical_open.py > reproduced.json
    diff -u experiments/mechanical_open_results.json reproduced.json

Executed 1496 segment/reference instances, 89825 states, 198930 candidate shift pairs, 5559 selected lag certificates, 106125 actual agreeing-pair divisibility checks, 87346 subcritical prefix height checks. 2359 selected certificates had ell>=1. Maximum length 1024; 572 instances had noncoprime clocks. Seeds 3..1299 replayed until repeat or 96 steps; additional supercritical reference tests and seeded perturbed mechanical words realized by exact dyadic inversion. Instances can reuse states; counts are not independent samples. All assertions passed. In the initial run only subcritical references were tested; expanded the test to supercritical references for the slope-independent packing theorem and reran.

A concrete failure of omitting open boundary costs: seed 3 has distinct six-input word 110001 (states 3,5,8,4,2,1). At i=5,j=0 the circular words agree for two bits but the state difference is 2, not divisible by 4. The actual two-step word from i=5 is not the circular extension. This is why 2ell is explicitly reserved for endpoints.

Starting head bdf72ee has no push run. Compared to 4943c31, no Lean/workflow changes. Actual CI job 152304345954 in run 49475010441 re-read: 1062 build jobs, 986 declarations within the standard axiom allowlist. No new Lean verification; local lean/lake absent and git ls-remote failed DNS. Manuscript source addition not compiled. No proof of a uniform polynomial visit premise, sparse substitution premise, or descent. The cycle version is only a necessary low-visit/Hamming tradeoff. Next seek analogous packing with nonmechanical low-shift-complexity references supplied by actual prime constraints, or prove a genuinely independent restriction on large positive accumulated offsets from a fixed seed.
