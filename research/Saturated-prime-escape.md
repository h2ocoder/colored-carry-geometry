# Prime escape at saturated near returns, and sharp excursion cost

15 December 2026. Paper proof and exact constructions. Follow-up to
[Intermediate prime budget](Intermediate-prime-budget.md) and
[Finite prime avoidance](Finite-prime-avoidance.md). The new point is
simultaneous bounded run complexity, precision saturation, near return,
absence of every prescribed fixed extra prime in shifted observations,
and a sharp height excursion law. These are integer arcs, not closed
integer cycles. No priority or Lean verification claim.

## 1. Unavoidable rough part on a bounded-complexity return

Use the shortened map. A wave is a complete word 1^a 0^b with a,b>=1,
starting odd, reaching an even peak after a odd inputs, and ending
odd after b further zero inputs. Consider a genuine arc of at most r
waves, starting x, ending y, total length n and odd count s.
Let X=x+1, H=log_2 X, and a_0 the first odd-run length.
Thus v2(X)=a_0 exactly. Fix finite S containing 2,3 and define

    R_S(X) = product_(p not in S) p^v_p(X).

For every delta>0 and fixed r,S, if all wave boundary states are
sufficiently high, the intermediate-prime theorem with dictionary
{1,0}, L=1, and the first observation selected at every extra prime
gives

    n + log_2 (product_(p in S minus {2}) p^v_p(X))
      <= (1+delta) H.

Indeed D_2>=n, D_3>=v3(X). Splitting the exact factorization of X
and using v2(X)=a_0 yields the **rough-part lower bound**

    log_2 R_S(X) >= n-a_0-delta H.                   (1)

In particular suppose y<=C x for a fixed C>=1. The exact product
over all n shortened steps is

    y/x = (3^s / 2^n) product_(odd inputs z) (1+1/(3z)).

Hence s log_2 3 <= n+log_2 C. Since a_0<=s, put
c=1-1/log_2 3=0.369070246...; then

    log_2 R_S(X) >= c n - delta H - log_2(C)/log_2(3).   (2)

No monotonicity within the arc is required for (1)-(2), just high
boundaries and a fixed upper bound on its endpoint ratio. Constants
and the high-boundary threshold may depend on all fixed data.
For any family of such arcs with n->infinity, H->infinity,
and n/H->1, (2) implies

    liminf log_2 R_S(X)/H >= c

for EVERY fixed finite S, no matter how large that fixed set was
chosen. More precisely, when the first odd-run fraction a_0/H
converges, (1) and R_S(X)<=X/2^a_0 give the exact limit
log_2 R_S(X)/H -> 1-lim(a_0/H).
Thus prime mass at the height scale must escape fixed prime sets.

A useful contrapositive: on any such bounded-complexity return family
whose shifted starts have R_S(X)=X^o(1) for a fixed S (including
S-smooth shifted starts), one has n/H->0. This is a necessary
condition, not an assertion that actual Collatz cycles contain
smooth shifted starts or a logarithmically long low-complexity arc.

## 2. Sharp height excursion cost

Now assume that all states of the arc are at least x, that y/x->1,
and that n/H->1 in a family with n->infinity. Let P_max be the
largest raw state. The correction in the logarithm of the exact
product above is bounded by s/(3x ln 2)=o(1). Consequently
s log_2 3-n -> 0 and s/n->1/log_2 3.

If the first state of wave i is x_i, its peak P_i satisfies

    P_i+1=(3/2)^a_i (x_i+1),  hence P_i/x >= (3/2)^a_i.

There is a wave of odd length at least s/r. This proves the
finite inequality P_max/x >= (3/2)^(s/r) and the limiting one

    liminf log_2(P_max/x)/H >= c/r.                 (3)

So even a near-return with fixed wave complexity and dyadic
saturation must make a polynomial-in-x excursion above its start.
Conversely a family staying in a band with P_max/x=x^o(1)
cannot meet these three assumptions with fixed r.
Both (2) and (3) are sharp, as follows.

## 3. Exact saturated, prime-free, near-return construction

Fix r>=1 and ANY odd M coprime to 3 (one may take the product of
all desired extra primes). Choose L the common multiple of the
orders of 2 and 3 modulo M. Set alpha=log_2(3/2).
Choose integers K->infinity with 0<{alpha K}->0; this follows
from irrationality and density of fractional parts (or lower
continued-fraction approximants). Set

    k=L K, b=L floor(alpha K),
    lambda=3^k/2^(k+b)=2^(L {alpha K})>1, lambda->1,
    n=r(k+b).

The parity word is (1^k 0^b)^r. One wave has the affine map

    y = lambda (x+1) - 2^(-b).

There is a unique start class modulo 2^(n+1) realizing the whole
word and a final odd output: write its full affine map as
(Ax+B)/2^n with A odd, and solve Ax+B=2^n mod 2^(n+1).
For completeness, reduction modulo 2 forces the first prescribed
parity because the suffix multiplier is odd; after dividing the
first step, the same congruence applies to the suffix. Induct.
This ensures every prescribed odd and zero run, not just a final
integral quotient.

CRT also imposes x=1 mod 3M. Select the representative with

    2^(n+1) <= x < (3M+1) 2^(n+1).

Then H=n+O_M(1). The chosen x is a genuine local minimum with
an incoming odd-even pair: p=(4x-1)/3 is an odd integer greater
than x, T(p)=2x, T(2x)=x. The entire constructed forward arc
remains at least x, since every wave's endpoint strictly exceeds
its input and every intermediate state lies above one of its
two endpoints. For fixed r, applying the wave affine map gives
x_i/x->1 uniformly, including the final y. Thus y/x->1 from
above, but y never equals x.

Every wave input, peak, and output is 1 modulo M: the homogeneous
odd-run factors 3^k/2^k and the even-run factor 2^(-b) are units
equal to one modulo M. Moreover within each odd chunk the
shifted state z+1 remains coprime to M (it is multiplied by
3/2); within each even chunk the unshifted z remains coprime
to M. At boundaries both shifted and unshifted representations
are coprime to M since the raw state is 1 mod M. All extra-prime
charges in the intermediate-prime theorem vanish, including
every repeated-distinct selection.

Exactly D_2=n, because v2 of each odd-chunk input plus one is k,
and v2 of each even-chunk input is b. Also D_3=0 for sufficiently
large k. Initially x+1=2 mod 3. The raw even peak after an odd
chunk is -1 mod 3. At a later odd-run input x_i,

    2^b(x_i+1)=3^k u_(i-1)+2^b-1,
    u_(i-1)=(x_(i-1)+1)/2^k.

For odd b, v3(2^b-1)=0; for even b it is 1+v3(b/2)
(by the elementary lifting-the-exponent identity). This is <k
for all sufficiently large k since b=O(k). Thus v3(x_i+1)
is this small valuation, and D_3 discounts the already completed
i*k odd inputs. The maximum is attained at the initial input.

Consequently the entire joint budget for S consisting of 2,3
and primes dividing M is exactly 2^n, while H=n+O_M(1).
The dyadic budget is saturated even though the extra-prime
charges are identically zero. This is stronger than merely
having small average prime valuations.

The largest peak satisfies
log_2(P_max/x)=k alpha+o(1), because all valley ratios x_i/x
tend to one. Hence the limit in (3) equals c/r.
Also X/2^k is odd and coprime to 3M, so

    log_2 R_S(X)/H = 1-k/H -> 1-1/(r log_2 3).

In particular r=1 attains the coefficient c in (2).
This gives a sharp family simultaneously for bounded complexity,
near-return, precision, extra-prime avoidance, and peak exponent.

## 4. Obstruction to making the prime set uniform

Suppose one attempted to extend the previous local inequality by
charging the entire odd part of the shifted start, using actual
variable prime factors instead of a fixed S, with a subpower loss
uniform in that prime set. In these examples, the dyadic charge
alone is already 2^n. The proposed additional charge X/2^k would give

    log_2 (2^n X/2^k) / H -> 2-1/(r log_2 3)>1.

Thus for any fixed delta below 1-1/(r log_2 3), such a uniform
extension is false. The actual theorem does NOT assert uniformity;
its excluded finite-height range depends on the prime set. This is
a precise obstacle to replacing the fixed-prime condition by a
product over all observed factors.

The construction also diagonalizes: for each j prescribe M_j to
include all primes 5<=p<=j. With M_j fixed choose K sufficiently
large from its lower approximants so lambda^r-1<1/j,
log_2(3M_j+1)/n<1/j, and k,n->infinity. Then all preceding
asymptotic conclusions still hold, while the least odd prime factor
of X (which is not divisible by 3) tends to infinity. This does
not give a rate for the least prime, a fixed starting seed, an
infinite trajectory, or a closed cycle.

The genuine positive result is (1)-(2): saturation forces prime
mass beyond every fixed family. The negative result is that
bounded local complexity, actual local minimum, arbitrarily close
relative return from above and saturation do NOT force a large
charge from any prespecified finite prime set. The exact return
required by a cycle is not achieved. In particular the construction
is not a counterexample to Collatz, and no global cycle incompatibility
has been established.

## 5. Executed checks

[Exact checker](../experiments/saturated_prime_escape.py).
Used lower approximants (K,d)=(53,31),(665,389), prime sets
{5}, {5,7}, {5,7,11,13}, and r=1,2,4,8. CRT/Hensel lift,
all wave affine/parity identities, local-minimum predecessor,
shifted prime avoidance, D_2=n and D_3=0, and finite peak inequality
checked exactly. 24 arcs, 1,297,320 parity steps certified via runs,
97,600 separately replayed step by step. Tested that the naive
all-prime charge exceeds X^(5/4) in every example. All assertions passed.
No factorization of the enormous rough part is needed; coprimality
and its exact bit length certify the claimed mass.

For S extra={5,7,11,13}, r=8, k=39900, b=23340:
n=505920; X bit length 505934; rough part bit length 466034;
D2=505920,D3=0; relative return gap about .021175049; observed
excursion exponent .04613260 versus limit c/8=.04613378.
The decimals are displays only. Smaller finite examples do not
necessarily have very small relative return gaps; it is the
approximant limit that ensures y/x->1. No Lean or manuscript changes.

Next: use full integer closure rather than local near-return to
constrain the escaped rough prime mass (e.g. a divisor relation
between shifted carry and the exact period denominator). A direct
uniform all-prime budget cannot work. Both scalar problems remain open.
