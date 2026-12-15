# Full-prefix ballot compatibility at an anchored minimum

December 15, 2026. This extends [Inverse-layers](Inverse-layers.md),
[Reverse-addresses](Reverse-addresses.md) and
[Minimum-anchored-inverse-compatibility](Minimum-anchored-inverse-compatibility.md).
The new result is an asymptotic logarithmic saving for the prefix-filter
capacity, not a cycle exclusion. The proof uses elementary tilted random-walk
counting (an auxiliary counting measure, NOT an assumption that Collatz parities
are independent). Ballot estimates are classical; novelty of this application
has not been established.

## 1. Sharp capacity of the full prefix barrier

Let p=log_3 2, alpha=H_2(p), and c>=0 fixed. Write S_i for the number of ones
in the first i positions of a binary word. Define

    L_q(c) = {words of length q : S_i-p*i > -c for 1<=i<=q}.

For positive q tending to infinity,

    |L_q(c)| = Theta_c(2^(alpha*q) / q^(3/2)).                 (1)

The endpoint-only constraint gives order 2^(alpha*q)/sqrt(q); retaining
every prefix instead of only the last pays an additional factor of order q.

**Proof of the upper bound.** Introduce independent Bernoulli(p) bits solely
to count words. The centered walk Z_i=S_i-p*i has variance per step
v=p*(1-p)>0 and increments bounded by one. Put theta=ln(p/(1-p))>0.
A word with Z_q=t has probability 2^(-alpha*q)*exp(theta*t).

We first record an elementary survival estimate for either the centered walk
or the walk with negated increments, started at x>=0. For l>=1,

    Pr_x(stay nonnegative up to l) <= C*(x+1)/sqrt(l).         (2)

To prove it take h=sqrt(l) (if x>=h, the displayed bound is trivial) and stop
on leaving [0,h). The exit values lie in [-1,0) or [h,h+1]. For the stopped
walk the function f(z)=z*(h-z) has drift -v at each unstopped step.
Consequently v E(tau wedge N) <= x*h+h+1, because f at the stopped time is
at least -(h+1). Pass to the limit to obtain finite E(tau). The stopped walk
is bounded, so its expectation at exit is x, and the upper-exit probability
is at most (x+1)/(h+1). Survival through l implies upper exit before lower
exit or tau>l. Markov's inequality and the expectation bound prove (2).

For q>=3 split the word into three contiguous pieces, the first and last of
length floor(q/3). Fix a possible endpoint t with t>=-c. The first piece
must survive from c. Reading the last piece backward, its negated increments
must survive from c+t. These two pieces are independent under the counting
measure. Once both are specified, the middle piece must bridge a specified
displacement. Its maximum point probability is O(1/sqrt(q)) by Stirling's
bound on binomial probabilities. Thus

    Pr(all prefixes admissible, Z_q=t)
      <= C'*(c+1)*(c+t+1)/q^(3/2).

Multiplying by 2^(alpha*q)*exp(-theta*t) and summing over the possible
t=k-p*q>=-c proves the upper bound. The lattice spacing is one and the sum
of (c+t+1)*exp(-theta*(t+c)) is uniformly bounded. In fact the constant
can be taken O((c+1)*exp(theta*c)) for c>=0, with p fixed.

For the lower bound take k=ceil(p*q). The total centered displacement is
strictly positive (p is irrational). Rotate each word with k ones just
after a minimum of its centered partial sums at times 0,...,q-1. All
proper rotated partial sums are strictly positive: for a non-wrapping
prefix this follows from the minimum and irrationality, and for a wrapping
prefix the positive total is added. Each resulting word has at most q
preimages under this rotation selection. So |L_q(0)|>=binom(q,k)/q.
Stirling gives the lower bound in (1); L_q(0) is contained in L_q(c).
No stochastic claim is made about a single actual orbit.

## 2. Uniform incoming-path capacity

Use the shortened scalar map and fix an integer target m>0. Count backwards
words of depth d with r odd inversions, all proper predecessor states >m
and all states units modulo three. Put delta=p*d-r. If delta<=0, no such
path exists. For 0<delta<=C0, any fixed C0, the number is

    O_C0(d^alpha / (log(d+1))^(3/2)).                          (3)

This improves the square-root logarithm denominator in Inverse-layers.md.

Indeed the inverse formula is x=(2^d*m-B)/3^r. Every reverse prefix has
positive excess of its power of two over its power of three. If its odd
positions are e_j, then e_j>=floor(j*log_2 3)+1. Hence
3^r-2^r<=B<=sum_j 3^(j-1)*2^(d-e_j,min)<r*2^d/3 for r>0.
The possible ancestors x lie in an interval of W consecutive integers
with W<=1+floor((B_max-B_min)/3^r)=O_C0(d). The case r=0 is trivial.

Set q=ceil(log_2 W); for sufficiently large d, q<d. Distinct candidate
ancestors x in this interval have different residues modulo 2^q, and
therefore different length-q forward parity words, by finite parity coding.
For every forward prefix with k=S_i odd inputs, the remaining reverse
prefix must satisfy 2^(d-i)>3^(r-k). Thus S_i-p*i> -delta at ALL
1<=i<=q, so the ancestor count is at most |L_q(C0)|. Applying (1)
and q<=log_2 d+O_C0(1) gives (3) (bounded q is harmless). This argument
counts paths to the fixed target, not all histories independently of m.
A distinct ancestor has at most one forward path of the given depth.

For a particular finite (d,r) an exact count can be computed by the
prefix DP with acceptance 0<=k<=r and 3^(r-k)<2^(d-i), using q as above.
This simple bound may be weaker than the circular-residue/unit filter
in Inverse-layers.md. For example at (512,323) the simple bound is 13
rather than the existing stronger 6. There is no claimed finite
improvement of that table.

## 3. A matching forward-minimum capacity and a two-sided count

For H>=2 consider possible integer minima m<=H of primitive positive
cycles having period n>floor(log_2 H). In the dyadic bin
2^j<=m<2^(j+1), j>=1, use the first j steps from m. Every endpoint is
strictly above m, and every odd input is >=m. For 1<=i<=j,

    1 < T^i(m)/m <= (3+2^(-j))^S_i / 2^i,
    S_i-p*i > -j/(3*2^j*ln 3) > -1.

The bin has width 2^j, so different m have distinct length-j parity
words. Equation (1) bounds the bin by O(2^(alpha*j)/j^(3/2)).
Summing the dyadic bins (including at most one value m=1) gives

    # possible minima <= O(H^alpha / (log H)^(3/2)).           (4)

This only uses the first logarithmically many steps and no external
cycle-length result. The same bound counts integers satisfying those
local minimum tests. Since each m allows exactly two unit address
classes modulo 3^(r+1) in Reverse-addresses.md, their fraction is at
most O(H^alpha /(3^r*(log H)^(3/2))), capped at one. In particular
for 3^r comparable to H the fraction tends to zero.

Combining (3) and (4) yields the bound

    O_C0((H*d)^alpha / ((log H)*(log(d+1)))^(3/2))             (5)

on pairs (m,incoming word) with m<=H, n>floor(log_2 H), d<n,
0<p*d-r<=C0, and satisfying the respective minimum tests. It is an
upper bound obtained by conditioning on m, not by assuming independent
forward and inverse words. It also bounds the number of different
incoming words, though several pairs may share a word. These conditions
alone allow many locally admissible pairs. There is no proof that a
hypothetical cycle has such a bounded-deficit proper incoming prefix
at a specified depth.

**Sharpness barrier for the forward local test.** Any word in L_q(0)
forces all its first q endpoints above its starting value, whenever
the word is realized by a positive integer, because 3^S_i>2^i and
the affine correction is nonnegative. Finite parity coding gives
exactly one representative for that word in [2^q,2^(q+1)).
Hence the number passing the local q-step minimum test in that bin
(without the additional three-unit restriction) is also
Omega(2^(alpha*q)/q^(3/2)). To impose the unit restriction, use
[2^q,4*2^q), which contains three representatives of each residue
and therefore two units modulo three. This establishes sharpness
for the relaxed local problem with a q-step horizon at comparable
height. It does not construct cycles or show that (5) is sharp.
Improving the exponent or eliminating all survivors requires
information beyond this prefix barrier.

## 4. Exact checks and next step

Run [inverse_ballot.py](../experiments/inverse_ballot.py); recorded
[output](../experiments/inverse_ballot_results.json). The script performed
98,298 exhaustive word/barrier comparisons (lengths 1..14, slacks 0,1,2),
6,333 positive-endpoint rotation checks, 4,059 direct inverse-layer counts
(1,915 nonempty) and 131,070 dyadic-bin starting-value checks (5,017
passed their local minimum test, all 5,017 satisfying the strict multiplicative
barrier in this tested range, with 10,034 unit lifts in the three-representative
construction). All assertions passed. Exact counts
of the prefix and endpoint-only languages were computed through q=1024;
the floating ratios in the output are only summaries of exact integers.
The q=243 count reproduces the number in Reverse-addresses.md.
At q=128,512,1024 the full-prefix counts are respectively about 4.136%,
1.644%,0.828% of the endpoint-only counts. These are not observed parity
frequencies of Collatz orbits.

No Lean edits, no new kernel verification, no external period exclusion.
The next step is to charge successive near-critical windows against one
shared integer orbit, with exact endpoint congruences and distinctness;
the sharp local-language construction shows why a stronger bound on
the same barrier alone cannot suffice. Both scalar problems remain open.
