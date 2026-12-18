#!/usr/bin/env python3
"""Independent recomputation of the K_pos table of Heterogeneous-motif-position-bounds.md, Sec. 3.
K_pos(b,d;q,h) = max over monotone grid paths (1,0)->(b,d) of
   sum_nodes (5/4) min(mu^(i-1+p) h^p, nu^(b+1-i)) + sum_horiz_edges (9/2) q min(mu^(i+p) h^p, nu^(b+1-i)).
Exact version: mu,nu replaced by rational upper bounds 317/300, 631/500, everything scaled to integers.
Also a high-precision version with the true mu=log9/log8, nu=log4/log3 to measure margins."""
from fractions import Fraction as Fr
import itertools, sys
import mpmath as mp
mp.mp.dps = 30
C = 4*10**15
TYPES = {"t>=2": (Fr(5), Fr(4)), "t>=3/const": (Fr(15, 7), Fr(16, 7)),
         "t>=8": (Fr(5, 4), Fr(7, 4)), "singleton": (Fr(1), Fr(8, 5))}

def kpos_exact(b, d, q, h, mu=Fr(317, 300), nu=Fr(631, 500)):
    # scale: S = mu.den^(b+d) * nu.den^b * h.den^d * q.den * 4 ; all weights become integers
    S = mu.denominator**(b+d) * nu.denominator**b * h.denominator**d * q.denominator * 4
    E = b+d
    MU = [S]
    for e in range(1, E+1):
        assert MU[-1]*mu.numerator % mu.denominator == 0
        MU.append(MU[-1]*mu.numerator//mu.denominator)
    HP = [Fr(1)]
    for p in range(1, d+1): HP.append(HP[-1]*h)
    def fwd(e, p):  # S*mu^e*h^p
        v = MU[e]*HP[p].numerator; den = HP[p].denominator
        assert v % den == 0
        return v // den
    NU = [S]
    for e in range(1, b+1):
        assert NU[-1]*nu.numerator % nu.denominator == 0
        NU.append(NU[-1]*nu.numerator//nu.denominator)
    def cap(i):
        return NU[b+1-i]
    qn, qd = q.numerator, q.denominator
    # node weight (5/4) w -> 5*qd*w/(4 qd) ; edge (9/2) q g -> 18*qn*g/(4qd)
    prev = None
    for i in range(1, b+1):
        cur = [None]*(d+1)
        ci = cap(i)
        for p in range(d+1):
            node = 5*qd*min(fwd(i-1+p, p), ci)
            cands = []
            if prev is not None and prev[p] is not None: cands.append(prev[p])
            if p > 0 and cur[p-1] is not None:
                cands.append(cur[p-1] + 18*qn*min(fwd(i+p-1, p-1), ci))
            if i == 1 and p == 0: cands.append(0)
            cur[p] = node + max(cands) if cands else None
        prev = cur
    return Fr(prev[d], S*4*qd)

def kpos_real(b, d, q, h):
    mu = mp.log(9)/mp.log(8); nu = mp.log(4)/mp.log(3)
    q = mp.mpf(q.numerator)/q.denominator; h = mp.mpf(h.numerator)/h.denominator
    MU = [mp.mpf(1)]
    for e in range(b+d+2): MU.append(MU[-1]*mu)
    HP = [mp.mpf(1)]
    for e in range(d+1): HP.append(HP[-1]*h)
    NU = [mp.mpf(1)]
    for e in range(b+1): NU.append(NU[-1]*nu)
    prev = None
    for i in range(1, b+1):
        cur = [None]*(d+1); ci = NU[b+1-i]
        for p in range(d+1):
            node = mp.mpf(5)/4*min(MU[i-1+p]*HP[p], ci)
            c = []
            if prev is not None: c.append(prev[p])
            if p > 0: c.append(cur[p-1] + mp.mpf(9)/2*q*min(MU[i+p-1]*HP[p-1], ci))
            if i == 1 and p == 0: c.append(mp.mpf(0))
            cur[p] = node + max(c)
        prev = cur
    return prev[d]

def brute(b, d, q, h, mu=Fr(317, 300), nu=Fr(631, 500)):
    best = None
    # allocation: d_1..d_b >=0 summing to exactly d
    for comp in itertools.product(range(d+1), repeat=b):
        if sum(comp) != d: continue
        tot = Fr(0); p = 0
        for i in range(1, b+1):
            cap = nu**(b+1-i)
            for j in range(comp[i-1]+1):
                tot += Fr(5, 4)*min(mu**(i-1+p)*h**p, cap)
                if j < comp[i-1]:
                    tot += Fr(9, 2)*q*min(mu**(i+p)*h**p, cap); p += 1
        best = tot if best is None or tot > best else best
    return best

# A. DP vs brute force on small grids
n = 0
for name, (q, h) in TYPES.items():
    for b in range(1, 6):
        for d in range(0, 5):
            assert kpos_exact(b, d, q, h) == brute(b, d, q, h), (name, b, d)
            n += 1
print("DP = brute force on", n, "small grids")
# B. monotonicity spot checks in b and d (exact)
for name, (q, h) in TYPES.items():
    for d in (0, 3, 7):
        vals = [kpos_exact(b, d, q, h) for b in range(1, 40)]
        assert all(vals[i] <= vals[i+1] for i in range(len(vals)-1))
    for b in (5, 30):
        vals = [kpos_exact(b, d, q, h) for d in range(0, 12)]
        assert all(vals[i] <= vals[i+1] for i in range(len(vals)-1))
print("monotonicity spot checks passed")

# C. thresholds: reported table
TABLE = {0: (706, 706, 706, 706), 1: (706, 706, 706, 706), 2: (680, 700, 706, 706), 5: (601, 652, 676, 684),
         10: (470, 572, 620, 637), 15: (340, 492, 565, 589), 20: (209, 412, 509, 541), 30: (132, 252, 397, 446),
         40: (128, 138, 286, 351)}
names = list(TYPES)
margins = []
for d, row in TABLE.items():
    for name, bmin in zip(names, row):
        q, h = TYPES[name]
        l = bmin-1
        if l >= 1:
            K = kpos_exact(l, d, q, h); assert K < C, (d, name, l, float(K))
            mlow = float(C/K)
        else:
            mlow = None
        if l + 1 <= 705:
            K2 = kpos_exact(l+1, d, q, h); assert K2 >= C, (d, name, l+1)
            mhigh = float(K2/C)
        else:
            mhigh = None
        # true-constant threshold
        lo, hi = 0, 706
        while hi-lo > 1:
            m = (lo+hi)//2
            if kpos_real(m, d, q, h) < C: lo = m
            else: hi = m
        margins.append((d, name, bmin, mlow, mhigh, lo+1))
        print(f"d={d:2d} {name:11s} table b>={bmin}: C/K(l)={mlow}  K(l+1)/C={mhigh}  true-constant min b={lo+1}")
        sys.stdout.flush()
print("all table entries reproduced exactly")
