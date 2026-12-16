"""Rational check of the 2,000-step continuation bound and its constants."""
from fractions import Fraction as F
from math import gcd

from exact_phase_transfer import N, S, log_bounds

K = 2000
SCALE = 2**128
BETA = F(41,20)


def upper_weight(cost):
    z = BETA * cost * F(693147,10**6)
    term = total = F(1)
    for i in range(1,21):
        term *= z / i
        total += term
    return (SCALE*total.denominator + total.numerator-1)//total.numerator


def weights(d):
    exact = F(2)**d * F(3)**(-(d*S//N))
    assert 1 <= exact < 3
    c = F((exact*2**40)//1,2**40)
    x, y = upper_weight(c*F(2,3)), upper_weight(c*F(8,9))
    assert 0 < y <= x < SCALE
    return x,y


def mul(x,w):
    return (x*w + SCALE-1) // SCALE


def check():
    lo2,hi2 = log_bounds(3)
    lo3,hi3 = log_bounds(2)
    assert F(693147,10**6) < lo2
    assert gcd(N,S)==1 and K < N
    assert F(S,N) < lo2/hi3 < hi2/lo3 < F(S,N)+F(1,2*K*N)
    phases = {j*S % N:j for j in range(K+1)}
    cuts = sorted(list(phases)+[N])
    wt = {d:weights(d) for d in range(-K,K)}
    peak = 0
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        a = b = c = SCALE
        for t in reversed(range(K)):
            lower = (l-t*S) % N
            upper = (u-t*S) % N or N
            assert upper-lower == u-l and not lower < S < upper
            x,y = wt[t-j]
            if lower < S:
                assert x <= SCALE//2
                a,b,c = a,mul(a+b,x),mul(b+c,y)
            else:
                a,b,c = a+b,mul(b+c,x),mul(2*c,y)
            assert a >= b >= c
        peak = max(peak,a)
    print("Cells checked", K+1)
    print("Largest rounded upper bound times scale", peak)
    print("Scale", SCALE)
    assert peak < SCALE*2**116
    A = F(5116201,10**6)
    rho = (1/A-F(116,K))/BETA
    assert F(67,1000) < rho < F(2,27)
    assert 1-lo3*F(67,2000) < F(9632,10000)
    print("Verified limiting ratio bound < 0.9632 conditional on the paper proof.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    check()
