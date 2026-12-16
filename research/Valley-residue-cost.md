# Sharp common-residue cost across an actual odd block

15 December 2026. Paper proof using Evertse (1984), with an exact
finite experiment. Strengthens [Common-residue-cost](Common-residue-cost.md)
without prescribing the modulus in advance. No claim of novelty or
kernel verification.

## 1. One complete odd block

For any positive odd x, write X=x+1=2^d u, with u odd and d>=1.
The first d-1 accelerated odd steps have exponent 1. The next has
exponent a+1, where a=v2(3^d u-1)>=1. Its output is

    y=(3^d u-1)/2^a.

This is an actual complete block of the odd map, including the case
d=1. It does not require x to be a local minimum. Let M be ANY odd
common divisor of x+1 and y+1, including the maximum one. Then

    M | u, M | 2^a-1,
    u=M t, 2^a-1=M k,
    2^a | 3^d t+k.                                  (1)

Indeed 2^a(y+1)=3^d u+2^a-1, and multiplication of
3^d M t=1 mod 2^a by k gives the last congruence. In fact the
maximum possible M is gcd(u,2^a-1), by the same identity.
This computes the modulus from the two real orbit endpoints.
There is no independence assumption about their residues.

## 2. A new cofactor charge

Let L=log_2(3), alpha=L-1. For each epsilon>0, uniformly over all
such blocks and all M, there is a positive ineffective constant c_e
such that

    t >= c_e M X^(-epsilon L),
    X^(1+epsilon L) >= c_e 2^d M^2.                 (2)

Proof: use [Evertse, On sums of S-units and linear recurrences,
Compositio Math. 53 (1984), Theorem 2, p. 228, equations (13)-(14)]
(https://www.numdam.org/item/CM_1984__53_2_225_0.pdf).
The original scanned statements on pp. 226 and 228 were inspected.
Take K=Q, n=1, S={infinity,2,3}, T={2}, and vector (A,B)=(3^d t,k).
Both coordinates and their sum are strictly positive, so all nonempty
subsums are nonzero. Both are odd, hence the maximum dyadic absolute
value is 1. For an integer z the product of the S-local absolute
values is its part prime to 6. Thus

    c_e H^(-epsilon) <= rough(A) rough(B) |A+B|_2
                       <= t k 2^(-a),

where H=max(A,B). Here A<=3^d u and B<2^a<=3^d u because y>=1.
Therefore H<=3^d u=X(3/2)^d<=X^L.
Since 2^a=M k+1, cancelling k gives (2). The dimension and set of
places are fixed, even as the modulus, the block and its length vary.

This improves the previous elementary estimate u>=M: up to an
arbitrarily small power of the initial height, u must contain TWO
copies of the common residue size. It is a numerical size inequality,
not a claim that M^2 divides u.

## 3. Sharp upper bound at a nondecreasing block

Independently, M y < 3^d u = X(3/2)^d. Hence

    X^(1+1/alpha+epsilon L)
       >= c_e M^(2+1/alpha) y^(1/alpha).             (3)

If y>=x, then y>=X/2. Consequently for every eta>0

    M <= C_eta X^(1/(2+1/alpha)+eta).                (4)

The exponent is about 0.26957. This holds for the actual largest
common odd divisor of the shifted endpoints; it need not be a
prespecified prime, prime power, or Mersenne modulus. It improves
the elementary exponent 1-1/L, about 0.36907, obtained by using
u>=M instead of (2). The general inequality (3) also quantifies
the price of an upper excursion without assuming y>=x.

The exponent in (4) is optimal. Let M_h=2^h-1, h>=2, and choose
d=b(h)=min{d:3^d>2^(d+h)}. Take the positive odd t<2^(h+1)
satisfying 3^d t=-1 mod 2^(h+1), and x=M_h 2^d t-1.
Then 3^d M_h t=1+2^h mod 2^(h+1), so a=h exactly. The block
multiplier exceeds one; its final output exceeds x, as do all
the proper outputs. Its maximum common odd divisor is precisely
M_h. The initial height is <=2^(2h+d+1), hence

    log_2(x+1) <= (2+1/alpha)h+O(1).

Define F(h) to be the least positive odd seed initially -1 mod
M_h which stays -1 mod M_h and never below the seed through its
first exponent >1. The earlier note establishes existence;
(4) and the explicit witness now give the sharp limit

    lim_{h->infinity} log_2(F(h)+1)/h = 2+1/alpha
                                      = 3.709511...

The earlier exponent 2.709511... was only a lower bound, not a
sharp seed estimate. The new lower bound has an ineffective onset;
the finite checks below do not establish a numerical crossover.

## 4. Cycle application without a coprimality assumption

For a positive odd cycle with s odd steps, E total halvings, and
D=2^E-3^s, let g=gcd(e_i-1)>0. The shifted affine equations imply
L0=(2^g-1)/gcd(2^g-1,D) divides each x_i+1, as in the prior note.
At its minimum m the next complete block ends at y>=m and has
a>=g. Since 2^a y=3^d u-1, we have 2^a<2(3/2)^d.
Thus (2) gives, for any epsilon>0,

    (m+1)^(1+epsilon log_2 3)
       >= c'_e L0^2 2^(g/alpha).

This uses the denominator cancellation exactly, with no coprimality
assumption. If gcd(2^g-1,D)=1 it strengthens the exponential
minimum lower bound from the previous note by a factor on the
scale of 2^g, up to arbitrarily small height powers. It says
nothing decisive when g=1 or when L0 is small. There is no proof
that g grows, or that a general cycle has a large common shifted
divisor. Likewise no claim that nondecreasing blocks must exist
on a divergent trajectory with large M.

## 5. Exact finite minimization

Run python3 experiments/valley_residue_cost.py. To determine F(h),
start with the explicit witness above. A better seed must have
d<=floor(log_2(witness+1)). Nondecrease implies a<=d, and preservation
of M_h implies h|a. For each such d,a the exact valuation fixes t
to one odd residue mod 2^(a+1), found by an inverse. The least
positive t minimizes x. If the block slope is less than one,
increasing t cannot repair a negative final-minus-initial value;
if the slope is at least one, the least t is already admissible.
Thus the finite scan is exhaustive for these specified Mersenne
moduli, not just sampled. Replay all minimizing blocks by the
ordinary accelerated map. Observed output:

    block checks, nondecreasing, nontrivial gcd: 100000 28627 1140
    h, minimum bits, d, a, cofactor bits: 2 9 4 2 3
    h, minimum bits, d, a, cofactor bits: 4 16 7 4 5
    h, minimum bits, d, a, cofactor bits: 8 31 14 8 9
    h, minimum bits, d, a, cofactor bits: 16 61 28 16 17
    h, minimum bits, d, a, cofactor bits: 32 117 55 32 30
    h, minimum bits, d, a, cofactor bits: 64 238 110 64 64
    h, minimum bits, d, a, cofactor bits: 128 474 219 128 127
    h, minimum bits, d, a, cofactor bits: 256 951 439 256 256
    exact minimization cases: 169225 moduli: 255

All assertions passed. The 100000 block checks test (1) and the
elementary inequalities, not the ineffective constant in (2).
The older CI log (job 152902375217, run 49645137935) was retrieved:
1219 build jobs and 1517 audited declarations within the allowlist.
No push workflow run returned for starting head 7e7a4904. Local
Lean/lake absent; git DNS resolution failed. New proof is not Lean
verified. No manuscript or Lean source changes; existing critical
dimension and complementary product preserved.

Next: derive a joint version of (2) for a chain of consecutive
blocks, with the shared endpoint factored only once, or show that
the forced arithmetic of upper exits from a genuine minimum
provides a modulus large enough to violate (3). A small gcd
remains compatible with all the present constraints. Neither
scalar problem is solved.
