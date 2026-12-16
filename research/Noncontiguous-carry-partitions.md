# Noncontiguous positive carry partitions and polynomial detection

15 December 2026. Paper proof and exact checker. Builds on
[Complementary cut prime sieve](Complementary-cut-prime-sieve.md).
No priority claim or Lean verification. This is a completeness theorem
for detecting uncancelled denominator factors, NOT a proof that any
such factor must exist for a nontrivial cycle.

## 1. Positive partitions

Write w_i in {0,1}, i=0,...,n-1, S_i=sum_(j<i) w_j, s=S_n.
In the all-step coordinate Z=2x+1,

    2 Z_(i+1)=3^w_i Z_i+1,
    D=2^n-3^s>0,
    C=sum_(i=0)^(n-1) c_i,
    c_i=2^i 3^(s-S_(i+1)),    v_2(c_i)=i.

The closing fraction is C/D and its reduced denominator is
q=D/gcd(D,C). Fix p^d||D, g=v_p(gcd(D,C))<d, M=p^(g+1).
Thus C is nonzero modulo M, with valuation g.

For ANY nonempty proper subset I of indices, define

    A=sum_(i in I) c_i, B=sum_(i not in I) c_i.

If A=0 mod M then v_p(B)=g, so this split certifies the entire
p^(d-g) factor of q. More generally a mismatch of clipped
valuations min(v_p(A),d), min(v_p(B),d) does the same, by
the ultrametric rule for C=A+B. The gcd/lcm support recipe in
the preceding paper applies unchanged, now to the cleared
summands instead of consecutive arc carries. A partition need
not correspond to two actual time arcs.

For 00011, c=(9,18,36,24,16), D=23, C=103. Every contiguous
cyclic cut misses 23, but I={0,2,3} gives A=69 and B=34.
This is a concrete strict improvement: two positive disjoint
subcarries expose p=23.

## 2. Local dyadic independence and Chowla growth

A consecutive block of length r, with local partial sums T_j
and total t, has local cleared carry weights

    b_j=2^j 3^(t-T_(j+1)), j=0,...,r-1.

The corresponding full-period weights equal these times a
common power of 2 times a nonnegative power of 3 (a unit mod M).
Every one of the 2^r subset sums of the b_j is different over
the integers: a difference of two distinct subsets has a unique
lowest 2-adic valuation, and therefore cannot vanish.

The block carry H=sum b_j satisfies

    H <= 3^r-2^r                                         (1)

by bounding each summand by 2^j 3^(r-1-j). If H<p then all
subset sums are distinct modulo p because they lie in [0,H].
The full-period block subset-sum set B, reduced modulo M,
has 2^r elements, contains 0, and every nonzero element is
a unit mod M.

Use classical Chowla's sumset theorem: for nonempty A,B in
Z/M with 0 in B and every other element of B coprime to M,
|A+B|>=min(M,|A|+|B|-1). See Yujie Wang, *A restricted
sumset analogue of Chowla's theorem*, Theorem 1.1,
https://borowiecki.dev/pdf/2612.06904 (the standard 1935
unrestricted theorem is quoted there). No recent restricted
sumset theorem is needed.

**Block coverage theorem.** Reserve one index to include and
a distinct index to exclude. Choose any collection of pairwise
disjoint consecutive blocks avoiding the two reserved indices,
with lengths r_j and local cleared carries H_j<p. If

    1 + sum_j(2^r_j-1) >= M,                            (2)

then a nonempty proper positive partition detects p^(d-g).

Proof: iterated Chowla bounds the sum of the block subset-sum
sets below by min(M,1+sum_j(2^r_j-1)); hence every residue
is attained. Target the negative weight of the forced-in index.
Take that index and the selected terms from the blocks.
The forced-out index stays in the complement. Both subcarries
are positive, and the first vanishes modulo M. QED.

For a word-independent bound reserve the first and last indices
and choose the largest r with 3^r-2^r<p. Partition the remaining
n-2 indices into blocks of size r and a remainder t<r. Then

    1+floor((n-2)/r)(2^r-1)+(2^t-1) >= p^(g+1)          (3)

is a sufficient test. This holds for prime powers, including
partially cancelled p-components. At g=0 this already yields
for every fixed eta>0 detection for p<=n^(1/(1-log_3 2)-eta)
for all sufficiently large n (exponent about 2.7095).
For a particular word one can instead choose blocks satisfying
the actual H_j<p, which is often much better than (1).

## 3. Stronger universal bound for contracting words

A word with t ones and e=r-t zeros maximizes its local carry
when all zeros precede all ones: swapping adjacent 10 to 01
increases the preceding two-step affine carry from 3 to 5
(the subsequent multiplier is positive), without changing
the two-step multiplier. Hence

    H <= (2^(e+1)-1)3^t - 2^r
      < 2^(1+r+(log_2 3-1)t).                         (4)

Let c=log_3 2, alpha=log_2 3-1 and fix 0<delta<1-c.
Contracting words obey s<c n. Define beta=1+alpha(c+delta)
=2-c+alpha delta. For sufficiently large p let

    r=floor((log_2 p-1)/beta).

Reserve first and last indices, partition the interior into
m=floor((n-2)/r) complete blocks of length r, ignoring the
remainder. At most cn/((c+delta)r) blocks have odd count
greater than (c+delta)r. Consequently the number L of good
blocks satisfies

    L >= m-cn/((c+delta)r)
      >= [delta/(c+delta)] n/r - 3.

Every good block has H<2^(1+beta*r)<=p by (4).
The block coverage theorem thus guarantees detection whenever

    1+L(2^r-1) >= p^(g+1).                              (5)

In particular there exist positive constants depending only
on delta, such that for p sufficiently large and n/r
sufficiently large, the left side of (5) is at least

    K_delta n p^(1/beta)/log p.

This is a uniform bound; no randomness or equidistribution
hypothesis occurs. At g=0, choosing delta sufficiently small
in terms of fixed eta>0, it follows that every uncancelled
prime p<=n^(E-eta) in any contracting word is detected for
all sufficiently large n, where

    E=(2-c)/(1-c)=3.709511291... .

Indeed 1-1/beta can be made arbitrarily close to (1-c)/(2-c),
so n p^(-(1-1/beta))/log p grows without bound throughout
that polynomial range. Bounded p are handled by singleton
blocks in (2). More generally for fixed g the same argument
gives exponents arbitrarily below 1/(g+1-1/(2-c)).
These are asymptotic sufficient ranges with constants depending
on the exponent margin; they are not claims of detection
exactly at n^E for every small n.

## 4. Exact validation

[Checker](../experiments/noncontiguous_carry_sieve.py).
Primitive contracting binary necklaces through length 14 and
seeded random contracting words at lengths 20,32,48,64,100,160.
Small words factored fully; larger words tested for primes
<=20000. Components with M>20000 skipped. For each eligible
component modular subset reachability is computed by exact
bitsets, reserving first index in and last index out. This is
not an optimized search. Each successful block threshold also
checks full residue coverage independently.

- 2,508 words, 4,937 eligible uncancelled components (17 with
  g>0).
- Contiguous cuts detected 3,607 components.
- Reserved positive partitions detected 4,398 components;
  813 were missed by every contiguous cut (the reserved
  subset condition also misses 22 components detected by arcs).
- Block coverage guaranteed 2,743 components, 39 beyond
  contiguous cuts; all assertions passed.
- Largest observed partition-only base prime was 19763 at
  length 64, M=19763, word
  0011001001000101011000010100000000010100111001100110001110101010.

The theorem is independent of these finite results.

## 5. What's still missing

For an actual integer cycle C=0 mod D, every positive partition
has matching clipped valuations at every prime of D: it simply
has A=-B mod D. Neither Chowla coverage nor existence of A=0
mod p^(g+1) contradicts this when g=d. The polynomial range is
for detecting an uncancelled denominator factor, not forcing
one to exist. It does not constrain the actual least prime of q
or of the escaping shifted orbit numerators. The next real
bridge is to force an asymmetric complement valuation without
assuming g<d, e.g. by bounding the possible magnitude/valuation
of the complementary terms at a strategically chosen modulus.
Do not interpret a completeness threshold as exclusion of
nontrivial integer cycles. Neither scalar conjecture is closed.
