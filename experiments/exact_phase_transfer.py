"""Rational checks and upper-rounded transfer for Exact-phase-transfer.md."""
from fractions import Fraction as F
from math import gcd

N = 58747876685935641174643852319853461199
S = 37065783360303743706198517700062797662
K = 248
SCALE = 1 << 256


def log_bounds(d, terms=160):
    x = F(1, d)
    lo = sum(2*x**i/i for i in range(1, 2*terms, 2))
    hi = lo + 2*x**(2*terms+1)/(1-x*x)
    return lo, hi


def clock():
    l2, u2 = log_bounds(3)
    l3, u3 = log_bounds(2)
    assert F(6931,10000) < l2
    assert F(10986,10000) < l3 <= u3 < F(1099,1000)
    lo, hi = N*l2-S*u3, N*u2-S*l3
    assert F(8653,10**42) < lo < hi < F(8654,10**42) < F(1,10**38)
    assert N*hi < l3 and gcd(S,N) == 1 and N > 2**125
    assert F(1,1-hi)*(F(2,1)/l3 + F(3,N)) < F(18206,10000)
    cuts = sorted([j*S % N for j in range(K+1)] + [N])
    gap = F(max(b-a for a,b in zip(cuts,cuts[1:])), N)
    assert gap < F(86,10000)
    m_bound = S/(3*lo)
    assert 27*m_bound*(gap*u3+3*hi) < 2**K
    # The irrational rotation log_3(2) is indistinguishable from S/N
    # for all the finite cut orders and floor decisions used below.
    eps = hi / (N*l3)
    assert 0 < eps < F(1,10**75)
    assert 2*K*eps < F(1,N)
    assert gap + 2*K*eps < F(86,10000)
    assert 27*F(86,10000)*u3 < F(256,1000)

    # Uniform discrepancy from a shorter approximant and the harmonic sum.
    a, q = 79335, 125743
    assert gcd(a,q) == 1
    assert F(a,q) - F(1,q*q) < l2/u3 < u2/l3 < F(a,q) + F(1,q*q)
    n0 = 2**125
    D = F(4,q) + 2*q*(1+125*u2)/(3*n0*l3)
    assert D < F(35,10**6)
    mean = F(2,1)/l3 + 2*D
    assert mean < F(182055,10**5)
    assert mean / 12 < F(15176,10**5)
    assert F(15176,10**5)/F(8,10**39) < 2*10**37
    assert F(256,1000)*2*10**37*n0 < 2**(K-1)

    # Discarded starts and local phase error.
    B = 3*(K+1)*(18*K+2)
    assert F(K,3*2**40) < F(1,10**9)
    Ef = (1-F(1,10**9))*(65-F(67*B,n0))/K
    assert F(26,27)*(1-F(27*2**40,n0)) > Ef
    assert Ef > F(65,K)-F(1,10**9) > F(262,1000)
    assert (F(182055,10**5)-Ef)/12 < F(7549,58125)
    print("General bound verified conditional on the transfer below.")
    return cuts


def weight(t, factor=F(2,3)):
    # Lower bound for 3^(1-theta) using the right edge of one cell.
    c = F(2)**t * F(3)**(-(t*S//N)) * (1-F(1,10**36))
    assert F(99,100) <= c <= F(3)
    v = c*factor*F(6931,10000)
    total = term = F(1)
    for i in range(1,13):
        term *= v/i
        total += term
    # The reciprocal of a positive partial exponential sum is an upper bound.
    return (SCALE*total.denominator+total.numerator-1)//total.numerator


def transfer():
    cuts = clock()
    phases = {j*S % N:j for j in range(K+1)}
    weights = {t:weight(t) for t in range(-K,K)}
    mass = 0
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        v = [SCALE]*3
        for i in range(K):
            lower = (l-i*S) % N
            upper = (u-i*S) % N or N
            assert upper-lower == u-l and not lower < S < upper
            w = weights[i-j]
            v[1:] = [(x*w+SCALE-1)//SCALE for x in v[1:]]
            if lower < S:
                v = [a+b for a,b in zip(v, v[1:]+[0])]
            else:
                v = [a+b for a,b in zip([0]+v, v+[0])]
        mass += sum(v)
    assert mass < SCALE*2**60
    print("Upper bound times scale", mass)
    print("Scale", SCALE)
    # Costs at high shells cover all omitted starts in the Jensen estimate.
    assert F(8,27) > F(65+2,K)
    cap = (F(18206,10000)-F(65,K))/12
    assert cap < F(13,100)
    print("Upper coefficient", cap, "strictly below 13/100")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    transfer()
