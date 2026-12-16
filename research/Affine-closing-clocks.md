# Affine closing clocks and complete prime-power spectra

16 December 2026. Follows [Totient order budget](Totient-order-budget.md)
and [Complementary cut prime sieve](Complementary-cut-prime-sieve.md).
Paper proof, exact checker, no priority or new kernel-verification
claim. Separates what multiplicative orders can certify from
the genuinely additive condition for a cycle.

## 1. The order ratio recovers the reduced denominator

For a nonempty shortened binary word of n steps and s odd
inputs, use the ordinary carry C: Q y=P x+C, Q=2^n, P=3^s.
Assume D=Q-P>1 and put q=D/gcd(D,C). (D=1 has no denominator
obstruction.) D is odd, and is coprime to 6 if s>0. For an
all-even word (s=0), D may be divisible by 3; for instance n=2
has D=3. The affine-order argument requires only that D is odd
and Q is a unit modulo D. The identical arguments work
for all-step shifted carries preserving q.

For each k>=1 work modulo m=D^k. The full word defines an
affine permutation
    F(z)=A z+B, A=P/Q, B=C/Q mod m.
Let d=v_p(D)>0 for p|D. As A-1=-D/Q, the usual odd-prime
lifting-the-exponent identity gives
    v_p(A^r-1)=d+v_p(r)
for positive r, interpreting the rational expression with
unit denominator. Thus the multiplicative order of A mod
D^k is exactly L=D^(k-1).

More generally the displacement after r repetitions is
    F^r(z)-z=(C-Dz)/Q * (1+A+...+A^(r-1)).
The geometric sum has p-valuation v_p(r). Therefore the
least positive return time of ANY residue z is exactly
    per_m(z)=m/gcd(m,C-Dz).                          (1)

For each p|D, if c=v_p(C)<d, all z have v_p(C-Dz)=c.
If c>=d, one can choose z with v_p(C-Dz)=d. These choices
can be made simultaneously by CRT. Consequently the lcm
of all residue periods, i.e. order of the permutation, is

    ord_(D^k)(F)=D^(k-1)*q.                           (2)

Hence the ratio of affine order to multiplicative order
is q at EVERY precision. Integer closure is equivalent to
these orders agreeing. This is an exact alternative of
the carry divisibility test, not an independent assumption
or a proof that q>1 for every nontrivial word.

At multiplier order L there is even a precise pure
translation:
    F^L(z)=z+L*(C/Q mod D) mod D^k.                  (3)
To prove this use A=1-D/Q and expand
    (1+A+...+A^(L-1))=sum_(j=1)^L binom(L,j)(A-1)^(j-1).
For p|D, v_p(binom(L,j))>=v_p(L)-v_p(j) and
(j-1)d-v_p(j)>=d for j>=2 since p is odd (v_p(j)<=j-2). Thus all terms
other than j=1 vanish modulo D^k. The translation in
(3) has order q. This supplies a factorization-free
certificate: compose and power the affine word at any
precision, read its residual translation, then take gcd.
No new obstruction is obtained merely by increasing k.

## 2. Complete spectrum of affine return clocks

At p^(kd), with c as above (c=infinity if C=0), distinguish
two cases:

- c<d: every one of the p^(kd) residues has period
  p^(kd-c); no fixed residues.
- c>=d: choose a fixed residue solving D z=C mod p^(kd).
  Translation of the origin makes F multiplication by A.
  For each j=0,...,(k-1)d, precisely p^d*phi(p^j) residues
  have period p^j (phi(1)=1).

The second count also follows directly from (1), since
z -> (C-Dz)/p^d ranges uniformly over residues modulo
p^((k-1)d), each repeated p^d times. Combine these counts
using CRT: multiply counts, take lcm of component periods.
The number of permutation cycles of each length is the
corresponding number of residues divided by that length.

Thus all rotations have identical full spectra (the
clipped valuations min(c,d) are invariant). At k=1 every
residue has period q and all cycles have the same length,
whereas lifting k exposes a genuine distribution at each
cancelled prime. At k>=2 the minimum period is
    product_(p|D, c<d) p^(kd-c).
For integral closure, all D^k permutations have D fixed
residues, exactly the lifts of X=C/D modulo D^(k-1).
The spectra cannot distinguish words with the same
gcd(D,C). They are not an extra independent cycle filter.

Example n=6,s=2: Q=64,P=9,D=55. Primitive words 000011
and 000101 have carries 80 and 56 respectively; q=11
and 55. Same multiplicative permutation order (55^(k-1)),
distinct affine orders. This concrete difference cannot
be detected from the homogeneous relation 2^6=3^2 mod 55
alone.

## 3. Coherent open paths and the fixed-seed gap

For a genuine integer arc x->y with contracting
homogeneous multiplier, C-Dx=Q(y-x). Equation (1) yields
    per_(D^k)(x)=D^k/gcd(D^k,y-x).
Also q=D/gcd(D,y-x). In particular a nonzero near return
has q>=D/|y-x|. If its displacement is subexponential in
log D, nearly all logarithmic closing-denominator mass
survives cancellation. This is a necessary condition on
an observed arc, not a claim that a near return occurs
or that it must descend. Exact return is precisely the
exception of zero displacement.

## 4. Why the global multiplicative relation cannot force
short relations without more integrality information

Take odd prime s>=5 and n=bitlength(3^s)+1. Then
s<n<2s, gcd(n,s)=1, and D=2^n-3^s>2^(n-1).
For the primitive packed word 1^s 0^(n-s), its positive
rational closing value is C/D with C=3^s-2^s. We have
    gcd(D,C)=gcd(2^(n-s)-1,3^s-2^s)
because 2^s is a unit at the odd prime factors of C.
Thus q>2^(s-1). The rational closing points of all
rotations are positive, but they do not close integrally.
The relation 2^n=3^s holds mod q, exactly as mod D.

Use the two-generator short-relation modulus M_R* from
Totient-order-budget, log_2(M_R*)=O(R^3).
For any R=o(s^(1/3)), log_2 gcd(q,M_R*)=o(log_2 q).
Hence almost all logarithmic uncancelled denominator
mass in this explicit family consists of prime-power
layers with no nonzero signed relation in [-R,R]^2,
despite the exact global primitive relation.

This rules out deducing a substantial short-relation
mass from the homogeneous closing equation and positive
rational closure alone. It is not a nontrivial integer
cycle witness. The desired contradiction would require
D|C, not merely a rational closing point or the long
homogeneous relation. The previous high-order results
concern shifted orbit peaks, not the closing denominator;
do not identify their prime supports.

## 5. Executed verification and limits

[Exact checker](../experiments/affine_closing_clock.py).
Executed Python/SymPy: primitive contracting binary
necklaces through length 12 (584 words, D>1); seeded
random words of lengths 20,40,80,160,320, independently
lifted into genuine positive integer arcs (196 arcs);
44 packed witnesses with prime s<200. In total 2,668
precision-lift identities, 558 full permutation spectra
and 995,900 enumerated residues, all assertions passed.
Full enumeration limited to m<=4000. Larger moduli use
exact modular affine exponentiation and gcds, not a
discrete log or factorization assumption.

Actual prior CI job 152902375217 reread: 1,219 successful
build jobs and 1,517 audited declarations. Comparison to
bc13ec4d shows no Lean, manuscript, or workflow changes.
No new kernel-verification claim. Both scalar problems
remain open. Next seek an upper constraint on the
translation defects across coherently correlated arcs at
a fixed seed or actual integer cycle; homogeneous orders
and even the full affine spectra are equivalent closure
tests, not forced incompatibilities.
