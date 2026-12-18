"""Return times of the second-layer clock (Drop-phase-lock.md section 6), by rotation."""
import mpmath
from fractions import Fraction as Fr
mpmath.mp.dps = 50
eta = 6-mpmath.log(2)/mpmath.log(mpmath.mpf(9)/8)
print('eta', mpmath.nstr(eta, 15), 'rho', mpmath.nstr(2*eta, 15))
def returns(a):
    lv = lambda x: mpmath.log(x)/mpmath.log(mpmath.mpf(9)/8)
    x0 = lv(mpmath.mpf(a.numerator)/a.denominator)
    pts = set([x0, mpmath.mpf(1)])
    for k in range(1, 400):
        for base in (x0, mpmath.mpf(0)):
            y = base + k*eta; y = y - mpmath.floor(y)
            if x0 < y < 1: pts.add(y)
    pts = sorted(pts)
    res = []
    for lo, hi in zip(pts, pts[1:]):
        mid = (lo+hi)/2
        for k in range(2, 400, 2):
            y = mid - k*eta; y = y - mpmath.floor(y)
            if x0 < y < 1: break
        if res and res[-1][0] == k: res[-1] = (k, res[-1][1], hi)
        else: res.append((k, lo, hi))
    return res, x0
for a in (Fr(11202, 10000), Fr(11213, 10000)):
    res, x0 = returns(a)
    print('returns into (%s, v): phase window (%s,1)' % (float(a), mpmath.nstr(x0, 8)),
          [(k, mpmath.nstr(lo, 8), mpmath.nstr(hi, 8)) for k, lo, hi in res])
    # distance of each breakpoint from the nearest point x0+{k eta} etc. to judge robustness
