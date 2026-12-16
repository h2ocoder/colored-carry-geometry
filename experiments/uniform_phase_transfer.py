"""Check the composable transfer in Uniform-phase-transfer.md."""
from fractions import Fraction as F

from exact_phase_transfer import K, N, S, SCALE, clock, weight


def check_prefixes(beta, units):
    cuts = clock()
    phases = {j*S % N:j for j in range(K+1)}
    den = SCALE**(beta-1)
    weights = {t:(weight(t)**beta+den-1)//den for t in range(-K,K)}
    peak = [0]*(K+1)
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        v = [SCALE]  # a single starting state in shell zero
        for i in range(K):
            lower = (l-i*S) % N
            upper = (u-i*S) % N or N
            assert upper-lower == u-l and not lower < S < upper
            w = weights[i-j]
            if lower < S:
                # For an ideal phase below log_3(2), c >= 3/2 exactly.
                w = min(w,SCALE//(2**beta))
            v[1:] = [(x*w+SCALE-1)//SCALE for x in v[1:]]
            if lower < S:
                v = [a+b for a,b in zip(v, v[1:]+[0])]
            else:
                v = [a+b for a,b in zip([0]+v, v+[0])]
            peak[i+1] = max(peak[i+1],sum(v))
    # f = units/1000. At the full length no additive overhead is needed.
    assert peak[K]**1000 < SCALE**1000 * 2**(units*K)
    for t in range(1,K+1):
        assert peak[t]**1000 < SCALE**1000 * 2**(units*t+1200)
    print(K*(K+1), "prefix masses checked for beta", beta)
    print("Largest full block mass times scale", peak[K])
    print("Scale", SCALE)


def check_regime(T, A, C, beta, rate, bits, loss, cap):
    # L >= T and m <= n^A 2^C. Use v >= A*T+C+1 here.
    from math import ceil
    v = ceil(A*T+C+1)
    D = max(K,v)
    assert 3*(D+1) < 2**bits
    assert 100*v*10**6 < 3*2**T
    assert 3*(D+1)*(18*v+2)*10**4 < 2**T
    b = ((T-bits-F(6,5))/v-rate)/beta
    assert b > 0 and b+F(2,70) < F(8,27)
    assert A*T+C >= 70 and A >= 2 and C >= 0
    assert (1-F(1,10**6))*(b-F(1,10**4)) > F(loss,10**4)
    assert F(26,27)*F(73,100) > F(loss,10**4)
    assert (F(18205,10**4)-F(loss,10**4))/12 < F(cap,10**4)
    print("T =",T,"A =",A,"C =",C,"loss >",F(loss,10**4),"cap <",F(cap,10**4))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    from cycle_spread import L3, DISC, check_periods
    check_periods()
    assert 2/L3 + 2*DISC < F(18205,10**4)
    check_prefixes(1,210)
    check_prefixes(3,24)
    for row in [(36,2,6,1,F(21,100),10,1030,1432),
                (125,2,6,1,F(21,100),10,2320,1324),
                (256,2,12,1,F(21,100),11,2540,1306),
                (4096,F(143,10),9,3,F(24,1000),18,150,1505),
                (125,2,0,1,F(21,100),10,2430,1315),
                (256,2,0,1,F(21,100),11,2650,1297)]:
        check_regime(*row)
