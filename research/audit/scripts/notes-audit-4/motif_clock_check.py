#!/usr/bin/env python3
"""Independent check of Section 1 of Heterogeneous-motif-position-bounds.md.
Exact integer / Fraction arithmetic only (logs decided by integer power comparisons)."""
from fractions import Fraction as F
import itertools, random, math

def T(n):
    return (3*n+1)//2 if n % 2 else n//2

def run(x):
    """one complete run from n=6x+1; return (label a, number of even steps e, next n)"""
    n = 6*x+1; a = 0
    while n % 2:
        n = T(n); a += 1
    e = 0
    while n % 2 == 0:
        n //= 2; e += 1
    return a, e, n

def affine(w):
    """compose F_a over the word w directly with Fractions: returns N,D,c"""
    N = 1; D = 1; c = F(0)
    # map x -> (N x + c)/D ; apply F_a: x -> (3^a x + 3^(a-1)-2^(a-1))/2^(a+1)
    for a in w:
        N, D, c = N*3**a, D*2**(a+1), c*3**a + (3**(a-1)-2**(a-1))*D
    assert c.denominator == 1
    return N, D, int(c)

# 0. single-label shift p_a in (1/3,1]
for a in range(2, 200):
    p = F(3**(a-1)-2**(a-1), 3**a-2**(a+1))
    assert F(1,3) < p <= 1
# 1. eta < 8/5 ; constants
assert 3**5 < 2**8
for t, (q, h) in {2: (F(5), F(4)), 3: (F(15,7), F(16,7)), 8: (F(5,4), F(7,4))}.items():
    eta_u = F(8,5)
    assert F(t)/(t-eta_u) == q, (t, q)
    assert 1 + (eta_u-1)*q == h
# 2. sample words: convexity bound 0<c<=L, c prime to 6
rng = random.Random(1)
words = []
for r in range(1, 5):
    for w in itertools.product(range(2, 7), repeat=r):
        words.append(list(w))
for _ in range(300):
    words.append([rng.randint(2, 40) for _ in range(rng.randint(2, 7))])
for w in words:
    N, D, c = affine(w)
    L = N-D
    assert L > 0 and 0 < c <= L and 3*c > L and math.gcd(c, 6) == 1, w
print("words checked for 0<c<=L, 3c>L, gcd(c,6)=1:", len(words))

# 3. repeated blocks: least positive residue, actual iteration, clocks
cnt = 0; runs = 0
def ilog_le(Q2, H, num, den):
    """decide 2^Q <= H^(num/den) exactly: 2^(Q*den) <= H^num"""
    return 2**(Q2*den) <= H**num
hetero = [w for w in words if len(set(w)) >= 2 and len(w) >= 2][:400]
for w in hetero:
    N, D, c = affine(w); L = N-D; S = sum(w); k = S+len(w)
    for t in range(2, 9):
        Dt = D**t
        x = (-c*pow(L, -1, Dt)) % Dt
        assert x > 0 and (L*x+c) % Dt == 0
        y = x
        for _ in range(t):
            for a in w:
                aa, e, n = run(y)
                assert aa == a and e == 1 and n % 6 == 1
                runs += 1
                y = (n-1)//6
        z = y
        assert Dt*(L*z+c) == N**t*(L*x+c)
        assert Dt <= L*x+c <= N*(x+1)
        H6 = 6*(x+1); Z6 = 6*(z+1); Q = t*S
        # Q log2 <= q H(x), H(z) <= h H(x)
        assert ilog_le(Q, H6, 5, 1) and Z6 <= H6**4
        if t >= 3:
            assert 2**(7*Q) <= H6**15 and Z6**7 <= H6**16
        if t >= 8:
            assert 2**(4*Q) <= H6**5 and Z6**4 <= H6**7
        cnt += 1
print("repeated heterogeneous blocks checked:", cnt, "complete runs:", runs)

# 4. probe the unproved (15/7,16/7) pair at t=2 on small x: search all x up to bound for t=2 blocks
#    (purely exploratory; the note does not claim this pair)
viol = 0; tested = 0
for w in hetero[:200]:
    N, D, c = affine(w); L = N-D; S = sum(w)
    D2 = D*D
    x0 = (-c*pow(L, -1, D2)) % D2
    tested += 1
    H6 = 6*(x0+1); Q = 2*S
    if 2**(7*Q) > H6**15 or (6*((N*N*x0 + (N+D)*c)//D2 + 1))**7 > H6**16:
        viol += 1
print("t=2 probes of (15/7,16/7):", tested, "violations:", viol)
