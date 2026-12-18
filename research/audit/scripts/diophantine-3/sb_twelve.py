"""Cycle-product-band section 3/4 arithmetic (auditor script).

(a) brute force: s*|n - s rho| > 1/8230 for all s <= 10^6 (nearest n),
    using rigorous rational bounds for rho.
(b) Using the certified CF terms (cf_terms.txt from cf_rho.py), the minimum
    over k of 1/(a_{k+1}+2) and the structure of the bound.
(c) twelve-phase constants, exact.
(d) Stern-Brocot walk: intervals [b, q+b) yielded at each upper update,
    contiguity from 1, coverage of [1, 2^130], m0 = 1+floor(3b/(8(a-rho_+ b))),
    max m0 over intervals with b < 2^36, number of intervals with end > 2^36.
"""
from fractions import Fraction as F
from math import floor
import math


def rho_bounds(N=1200):
    # ln2 = sum 1/(k 2^k), ln(3/2) = sum 1/(k 3^k)
    lo2 = 0
    k = 1
    while (1 << max(N-k, 0))//k and k <= N:
        lo2 += (1 << (N-k))//k
        k += 1
    hi2 = lo2+(k-1)+2
    lo3 = 0
    k = 1
    p = 3
    while (1 << N)//(k*p):
        lo3 += (1 << N)//(k*p)
        k += 1
        p *= 3
    hi3 = lo3+(k-1)+2
    return F(lo3, hi2), F(hi3, lo2), F(lo2, 1 << N), F(hi2, 1 << N)


rlo, rhi, ln2lo, ln2hi = rho_bounds()
print("rho in [%.20f, %.20f], width %.3e" % (float(rlo), float(rhi), float(rhi-rlo)))

# (a) brute force small s
worst = None
for s in range(1, 10**6+1):
    # nearest n: both bounds must give same rounding
    n1 = round(s*rlo)
    n2 = round(s*rhi)
    assert n1 == n2
    n = n1
    lower = min(abs(n-s*rlo), abs(n-s*rhi)) if (n-s*rlo)*(n-s*rhi) > 0 else 0
    assert lower > 0
    val = s*lower
    if worst is None or val < worst[0]:
        worst = (val, s, n)
    assert 8230*val > 1, s
print("(a) min s*|n-s rho| over s<=1e6: %.6e at s=%d (n=%d); 1/8230 = %.6e"
      % (float(worst[0]), worst[1], worst[2], 1/8230))

# (b) CF terms
terms = list(map(int, open(__import__("os").path.join(__import__("os").path.dirname(__import__("os").path.abspath(__file__)), "cf_terms.txt")).read().split()))
print("(b) CF terms:", len(terms), "max", max(terms), "-> bound 1/(max+2) =", "1/%d" % (max(terms)+2))

# (c) twelve-phase constants
assert F(7, 12) < rlo and rhi < F(337, 576)
eta_hi = F(337, 576)-F(7, 12)
assert eta_hi == F(1, 576)
# 11*(1/576 + 1/(2m)) < 1/48  <=>  m > 3168
mthr = None
for m in range(3160, 3180):
    if 11*(F(1, 576)+F(1, 2*m)) < F(1, 48):
        mthr = m
        break
print("(c) 11(1/576+1/(2m))<1/48 first holds at m =", mthr)
assert 64**48 > 2*63**48          # 2^(1/48) < 64/63
assert 2*17**12 > 18**12          # 2^(-1/12) < 17/18
bound = F(64, 63)*sum(F(17, 18)**j for j in range(12))/12
print("    rational bound (64/63)(1/12)sum(17/18)^j =", float(bound))
assert bound < F(76, 100)
true = 2**(1/48)/12*sum(2**(-j/12) for j in range(12))
print("    true constant 2^(1/48)/12 * sum 2^(-j/12) = %.6f (float)" % true)
assert ln2lo > F(69, 100)
# m < (0.76/(3*0.69)) / (n/s - rho) and 0.76/2.07 < 3/8
print("    0.76/(3*0.69) =", float(F(76, 100)/(3*F(69, 100))), "< 3/8:", F(76, 207) < F(3, 8))
# also log2(1+1/(3x)) < 1/(3x ln2) <= 1/(2m)*(2/(3 ln 2)) ; 2/(3 ln2) < 1
assert 2/(3*ln2lo) < 1

# (d) Stern-Brocot
p, q, a, b = 0, 1, 1, 1
intervals = []
LIM = 1 << 130
while True:
    assert a*q-b*p == 1 and F(p, q) < rlo and rhi < F(a, b)
    if q+b > LIM:
        intervals.append((a, b, q+b))
        break
    mid = F(a+p, b+q)
    if mid > rhi:
        intervals.append((a, b, q+b))
        a, b = a+p, b+q
    elif mid < rlo:
        p, q = a+p, b+q
    else:
        raise AssertionError("undecided mediant")
# contiguity
assert intervals[0][1] == 1
for (a1, b1, e1), (a2, b2, e2) in zip(intervals, intervals[1:]):
    assert e1 == b2, (b1, e1, b2)
assert intervals[-1][2] > LIM
print("(d) Stern-Brocot intervals:", len(intervals), "contiguous from s=1 to", intervals[-1][2].bit_length(), "bits")
best = (0, None)
nbig = 0
for a_, b_, e_ in intervals:
    assert rhi < F(a_, b_)
    m0 = 1+floor(F(3*b_, 8)/(a_-rhi*b_))
    if b_ < 1 << 36:
        assert m0 < 1 << 71
        if m0 > best[0]:
            best = (m0, (a_, b_, e_))
    if e_ > 1 << 36:
        nbig += 1
m0, (a_, b_, e_) = best
print("    max m0 over intervals with b < 2^36: log2 m0 = %.4f at a/b = %d/%d, interval end %d"
      % (math.log2(m0), a_, b_, e_))
print("    intervals with end > 2^36 (meeting [2^36,2^130]):", nbig, "-> x3 types =", 3*nbig)
# also check monotonic claim : compare with 4115 s^2 at s just below 2^36
print("    for comparison 4115*(2^36)^2 has log2 = %.3f" % (math.log2(4115)+72))
