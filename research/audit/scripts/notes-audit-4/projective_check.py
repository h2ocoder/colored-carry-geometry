#!/usr/bin/env python3
"""Independent checks for Projective-window-rigidity.md (exact integers / Fractions)."""
from fractions import Fraction as F
from math import gcd, comb
import itertools, sys

def v(n, p):
    n = abs(n); k = 0
    while n % p == 0: n //= p; k += 1
    return k

def motif(w):
    N = 3**sum(w); K = sum(w)+len(w); D = 2**K
    c = 0; Dacc = 1
    for a in w:  # apply run a after current prefix: x -> (3^a x' + e)/2^(a+1)
        c = 3**a*c + (3**(a-1)-2**(a-1))*Dacc; Dacc *= 2**(a+1)
    assert Dacc == D
    return N, D, c, sum(w), K

def runs_from(n, maxruns=10**6):
    out = []
    while n > 1 and len(out) < maxruns:
        if n % 2 == 0:
            e = 0
            while n % 2 == 0: n //= 2; e += 1
            out.append(('E', e, n)); continue
        a = 0; s = n
        while n % 2: n = (3*n+1)//2; a += 1
        e = 0
        while n % 2 == 0: n //= 2; e += 1
        out.append((s, a, e, n))
    return out

# 1. single-run output is 2 mod 3 in normalized coordinate for j>=2; expanding start is odd
for j in range(2, 30):
    for x in range(1, 200):
        num = 3**j*x + 3**(j-1) - 2**(j-1)
        if num % 2**(j+1) == 0:
            assert (num // 2**(j+1)) % 3 == 2
for x in range(1, 2000):
    n = 6*x+1; a = 0
    while n % 2: n = (3*n+1)//2; a += 1
    if a >= 2: assert x % 2 == 1
# 2. c,m,q prime to six; 1/3<p<=1 on many words
for r in range(1, 5):
    for w in itertools.product(range(2, 7), repeat=r):
        N, D, c, S, K = motif(list(w)); p = F(c, N-D)
        assert F(1, 3) < p <= 1 and gcd(c, 6) == 1 and gcd(p.numerator, 6) == 1 and gcd(p.denominator, 6) == 1
# 3. weak composition count
for S in range(2, 25):
    for K in range(S+1, 2*S):
        ell = K-S; E = 3*S-2*K
        if ell < 1 or E < 0: continue
        cnt = sum(1 for r in [ell] for w in itertools.product(range(2, S+1), repeat=r) if sum(w) == S) if ell <= 6 else None
        if cnt is not None:
            assert cnt == comb(E+ell-1, ell-1), (S, K)
print("composition count verified for ell<=6, S<25")

# 4. explicit witness
W = []
for seed, labels in ((65492203, [2, 1, 3, 2, 1, 2]), (47956039, [3, 1, 2, 3, 1, 3])):
    rr = runs_from(seed, 6)
    assert [r[1] for r in rr] == labels and all(r[2] == 1 for r in rr)
    Y = (rr[2][0]-1)//6; Z = (rr[3][3]-1)//6
    N, D, c, S, K = motif(labels[2:4]); p = F(c, N-D)
    assert D*Z == N*Y + c and (rr[2][0]-1) % 6 == 0
    ry = Y/p; rz = -Z/p - 1
    W.append((Y, Z, c, ry, rz))
    print("seed", seed, "valley", Y, "peak", Z, "carry", c, "shift", p, "r_y", ry, "r_z", rz)
assert W[0][3] == W[1][3] and W[0][4] == W[1][4] and F(W[1][0], W[0][0]) == F(67, 61) == F(W[1][1], W[0][1])
# maximality/flanking: run before central word is A preceded by expanding, after is A followed by expanding: by labels
print("witness verified; scale", F(W[1][0], W[0][0]))
# cross-seed peak collision
for z, w in ((52460, [3, 2]), (57620, [2, 3])):
    N, D, c, S, K = motif(w); p = F(c, N-D); print("peak", z, w, "r_z =", -z/p-1)

# 5. own scan of actual trajectories: exact clocks at fully flanked interfaces, and paired collisions
LIM = int(sys.argv[1]) if len(sys.argv) > 1 else 100000
visits = 0; classes = {}; paired = {}; pairedvis = 0; cross = 0; pairedcoll = 0
for seed in range(1, LIM+1):
    rr = [r for r in runs_from(seed)]
    # group into maximal blocks of single-even complete runs with x>0
    blocks = []; cur = None
    for r in rr:
        if r[0] == 'E' or r[2] != 1 or r[0] % 6 != 1 or r[3] % 6 != 1 or r[0] == 1 or r[3] == 1:
            cur = None; blocks.append(None); continue
        isA = r[1] == 1
        if cur is not None and cur['A'] == isA:
            cur['labels'].append(r[1]); cur['z'] = (r[3]-1)//6
        else:
            cur = {'A': isA, 'labels': [r[1]], 'x': (r[0]-1)//6, 'z': (r[3]-1)//6}; blocks.append(cur)
    segs = []; s = []
    for b in blocks:
        if b is None:
            if s: segs.append(s)
            s = []
        else: s.append(b)
    if s: segs.append(s)
    seen = {}
    for g in segs:
        for i in range(1, len(g)-2):
            P, A1, M, A2 = g[i-1], g[i], g[i+1], g[i+2]
            if not P['A'] and A1['A'] and not M['A'] and A2['A']:  # valley of M
                N, D, c, S, K = motif(M['labels']); p = F(c, N-D); y = M['x']; u = len(A1['labels'])
                r = y/p; a, b = r.numerator, r.denominator
                assert v(a, 3) == u and v(a+b, 2) == K; visits += 1
            if P['A'] and not A1['A'] and M['A'] and not A2['A']:  # peak of A1
                N, D, c, S, K = motif(A1['labels']); p = F(c, N-D); z = A1['z']; vv = len(M['labels'])
                r = -z/p-1; a, b = r.numerator, r.denominator
                assert v(a, 3) == S and v(a+b, 2) == 2*vv; visits += 1
        for i in range(2, len(g)-2):
            l, a1, M, a2, rt = g[i-2:i+3]
            if l['A'] or not a1['A'] or M['A'] or not a2['A'] or rt['A']: continue
            N, D, c, S, K = motif(M['labels']); p = F(c, N-D); y, z = M['x'], M['z']
            key = (y/p, -z/p-1); pairedvis += 1
            if key in paired and paired[key][0] != y:
                y0, z0, c0, S0, K0 = paired[key]; lam = F(y, y0)
                assert (S0, K0) == (S, K) and F(z, z0) == lam and F(c, c0) == lam
                h, k = lam.numerator, lam.denominator
                assert h >= 5 and k >= 5 and gcd(h*k, 6) == 1 and c0 % k == 0 and c % h == 0 and F(1, 3) < lam < 3
                pairedcoll += 1
            paired.setdefault(key, (y, z, c, S, K))
print(f"seeds 1..{LIM}: clock assertions at {visits} flanked interface visits passed; paired visits {pairedvis}, "
      f"paired classes {len(paired)}, distinct-value paired collisions {pairedcoll}")
