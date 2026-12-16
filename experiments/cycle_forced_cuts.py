"""Exact intervals and arithmetic for research/Cycle-forced-cuts.md."""
from fractions import Fraction as F
from math import gcd
from cycle_product_band import log_bounds


def check():
    W, T = 72057431991, 114208327604
    assert gcd(W, T) == 1
    bits = 320
    a, b = log_bounds(5, bits)
    c, d = log_bounds(3, bits)
    q = 1 << (bits-1)
    ln2lo, ln2hi = F(c, q), F(d, q)
    mu0 = F((T-W)*c-W*b, W*q)
    mu1 = F((T-W)*d-W*a, W*q)
    m0, m1 = 1 << 71, 2964*10**18
    assert mu0 > 0 and F(327,1000)*ln2hi/mu0 < m1
    assert 3*m0*mu0 > F(541743758,10**9)
    assert W*W*mu1 < ln2lo and 2*W*W*mu1 < 2*ln2lo
    for g, cap in [(1, 61*10**9), (2, 33*10**9)]:
        s, N = g*W, g*T
        assert m1 < 4115*s*s and s < 2**50
        shift = 1 if g == 1 else 0
        h = pow(T, -1, W) if g == 1 else W
        n, r = divmod(h*N, s)
        assert r*W == s*shift and h < s
        # max absolute error in a shifted log ratio; exp(B)-1 <= B/(1-B).
        B = max(F(shift,W)*ln2hi+(s-h)*mu1,
                h*mu1-F(shift,W)*ln2lo)
        assert 0 < B < 1
        assert 2*m1*B/(1-B) < cap <= 2*3**22
        avg = (1/(2*ln2lo)+F(1,W))/(1-s*mu1)+F(3,W)
        upper = (1+1/(2*(1-B)))*avg/2
        assert upper < F(541010642, 10**9)
        rate = 4*(3*m0*mu0-upper)
        assert rate > F(29324, 10**7)
        print('s, N, h, n:', s, N, h, n)
        print('Required oriented cuts:', (s*rate).__ceil__(),
              'absolute state gap below', cap)
        if g == 2:
            assert 2*n == N and 2*h == s
            assert (s*rate).__ceil__() > 422600000


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
