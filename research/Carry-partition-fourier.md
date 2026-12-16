# Fixed-word carry coverage by centered-digit moments

15 December 2026. Paper proof, with exact finite checks. Follow-up to
[Noncontiguous carry partitions](Noncontiguous-carry-partitions.md).
The centered-digit/Hölder device adapts the method already used in
[Window prime cancellation](Window-prime-cancellation.md), which
averages over parity words of a fixed count. Here the parity word is
entirely fixed: only auxiliary choices of its carry terms vary.
No assumption of a random orbit or a prime modulus; no priority claim.

## 1. A deterministic modular covering lemma

Let M>=5 be coprime to 6, t in {1,2}, a=2^t, b=3^t,
L=ceil(log_a M), J=(a+b-1)/2, rho=1-4/(a+b)^2.
Consider any sequence of units u_j modulo M with

    a*u_(j+1) = 3^e_j*u_j mod M,   0<=e_j<=t.

The e_j may be arbitrary and fixed. Select K DISJOINT consecutive
blocks of L+1 indices (each has L internal transitions). Take
independent binary choices of the selected units, and optionally
a fixed translate. Reversing the order of a block does not change
its subset sums.

For every nonzero additive character k modulo M, let h_j be
the centered representative of k*u_j, so |h_j|<M/2. Write

    a*h_(j+1) - 3^e_j*h_j = M*d_j.

Then |d_j|<=J. The L-digit word determines k uniquely on a
given block. Indeed, subtract two lifts with the same digits:
a^L divides the initial difference, since a is coprime to 3.
The difference has absolute value <M<=a^L, so it is zero.
The starting unit then determines k. In particular no nonzero
character has the zero digit word.

A nonzero digit has at least one adjacent frequency with
|h_j|>=M/(a+b). Each such position covers at most two digits.
If r digits are nonzero, at least r/2 of the positions are large.
For |x|<=1/2, cos(pi*x)<=1-4*x^2: apply concavity of sin on
[0,pi/4] to sin(pi*|x|/2), then use the double-angle identity.
Thus the absolute Fourier product F_B(k) on a block obeys
F_B(k)<=rho^(r/2). Counting digit words rather than multiplying
a worst-case estimate by M gives the key bound

    sum_(k!=0) F_B(k)^K <= (1+2J*rho^(K/2))^L-1.       (1)

For K disjoint blocks, Hölder with exponent K bounds the
sum of the absolute products over all nonzero characters
by the same right hand side. This is a frequency sum,
not an independence assumption between blocks of the orbit.
Fourier inversion for a sum Y of independent auxiliary bits
therefore gives the uniform pointwise relative error

    |M*Pr(Y=z)-1| <= (1+2J*rho^(K/2))^L-1.             (2)

Extra free choices outside these blocks can only reduce the
absolute Fourier products; fixed choices only translate them.
For an elementary explicit threshold, take

    K_1=8*ceil(log_2(8L))            (t=1),
    K_2=60*ceil(log_2(24L))          (t=2).

Indeed (21/25)^4<1/2 and (165/169)^30<1/2; hence
2J*L*rho^(K/2)<=1/2, and
(1+1/(2L))^L<=exp(1/2)<2.
Every residue then has strictly positive probability,
so every residue is attained. More generally the right side
of (2) bounds the error for ANY K disjoint blocks; no frequency
union bound of size M is required. The K~log L threshold
would be lost by bounding only the maximum Fourier coefficient.

## 2. Application to carry partitions, with exact cardinality

For any binary word w of length n, let S_i=sum_(j<i) w_j,
s=S_n, and c_i=2^i*3^(s-S_(i+1)), the all-step shifted carry
weights, so C=sum c_i and D=2^n-3^s. In reverse chronological
order consecutive weights satisfy 2*u_(j+1)=3^e_j*u_j,
e_j in {0,1}. They are units modulo M. No contraction
assumption or actual closed orbit is required.

For the unbalanced partition version reserve the first term in
and last term out. The remaining n-2 consecutive weights cover
all residues if

    n-2 >= (L+1)*8*ceil(log_2(8L)),  L=ceil(log_2 M).    (3)

In particular a proper subset with sum 0 mod M exists;
the same statement holds for any target residue or fixed
assignment outside the selected disjoint free blocks.

For the balanced version use adjacent disjoint pairs, choosing
exactly ONE term from each pair. Their differences have the form

    c_(2j+1)-c_(2j) = (2-3^w_(2j+1))*v_j,
    v_j=2^(2j)*3^(s-S_(2j+2)).

The coefficient is +1 or -1. Switching the baseline choice
in negative pairs converts the sum to a translate of the
subset sum of positive v_j, with no change in cardinality.
Successive v_j satisfy

    3^(w_(2j+2)+w_(2j+3))*v_(j+1)=4*v_j.

In reverse these are precisely the t=2 recurrence above.
It follows that **for every prescribed cardinality h**, if

    min(h,n-h) >= (L+1)*60*ceil(log_2(24L)),
    L=ceil(log_4 M),                                   (4)

the sums of h distinct carry terms cover every residue modulo M.
Use min(h,n-h) consecutive pairs; fix all unused terms out
if h<=n/2, or all in otherwise. In particular an even-length
word has equal-cardinality complementary partitions with
arbitrary target residue whenever (4) holds at h=n/2.

Both (3) and (4) give simultaneous coverage modulo all M coprime
to 6 up to exp(c*n/log n), for a sufficiently small absolute
c>0 and sufficiently large n (natural logarithms). For example
c=1/1000 works for both in the central-cardinality case.
Indeed log_a M grows as log M/(t log 2), while K grows
as 2r log L/log 2 with r=4 or 30; at h~n/2, the required
total length is asymptotically (2r/(log 2)^2) log M log log M.
This strictly improves the earlier polynomial coverage range,
and applies to composite moduli, not only prime powers.

## 3. Denominator implication and its limit

Take D>0, s>0, p^d||D, g=v_p(gcd(D,C))<d, M=p^(g+1).
If (3) holds, or (4) holds at an interior cardinality h, choose
A=sum of selected terms with A=0 mod M. Its complement B=C-A
has v_p(B)=g, proving the uncancelled p^(d-g) component by the
valuation mismatch. Multiple different uncancelled prime
components can be exposed by ONE partition if the product
of their p^(g+1) moduli satisfies the threshold. The correct
joint price is that modulus, not a product of separate
probabilities. This is a completeness guarantee for the
positive partition sieve; it assumes the prime is uncancelled.

For integer closure C=0 mod D, all complementary valuations
match after clipping at d; (2) is entirely compatible with
this. The full denominator generally has exponentially many
possible residues, beyond the proved exp(c*n/log n) range.
Even simultaneous coverage of a smaller factor of D does
not control the complementary factor. This argument neither
forces an uncancelled component nor proves deterministic
descent of an actual positive seed. Do not treat the auxiliary
partition probability as a distribution on Collatz trajectories.

Potential next target: couple this exact-cardinality freedom
to restricted carry subsets arising from actual adjacent parity
swaps, or prove a one-word obstruction at the FULL denominator
by using arithmetic size and the small allowed quotient at the
minimum. The existing coverage theorem does not provide either.

## 4. Reproduction and verification scope

[Exact JavaScript checker](../experiments/carry_partition_fourier.js)
and [observed output](../experiments/carry_partition_fourier_results.json).
The experiment executed with integer/BigInt arithmetic. It
checks centered-digit injection and support for composite as
well as prime moduli, rational power-moment upper bounds,
full modular reachability of fixed words (including all-even,
all-odd and seeded mixed words), and the exact pair identity
and distinctness for every even-length binary word through 12.
The maximum tested modulus is 65,537; this is not a finite
verification of all moduli or of the asymptotic range.

The latest retrieved actual build/axiom audit is
[run 49645137935, job 152902375217](https://github.com/h2ocoder/colored-carry-geometry/actions/runs/49645137935/job/152902375217)
at bc13ec4d0c99f0d2a5a9aace9c8fc0a9f948948f: 1,219 build jobs,
1,517 declarations within the standard allowlist; lint and
leanchecker skipped. At starting head 59ce7dbca3d6372fae89059c8b3653922b111f6e
there was no returned push run and comparison against that
built head showed only research/experiment files. Existing
[CarryFrequency.lean](../lean/ColoredCarry/CarryFrequency.lean)
already verifies the t=2 digit recovery, nonzero digit support,
and digit bound in this recurrence. The Fourier/Hölder estimate,
t=1 version, and actual partition application are not Lean-verified.
Local Lean/lake absent and git ls-remote could not resolve github.com.
No Lean or manuscript edits, preserving the existing critical
dimension and complementary product. No main-branch changes.
Both scalar problems remain open.
