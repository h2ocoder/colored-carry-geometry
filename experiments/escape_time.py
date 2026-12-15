"""Exact comparisons for Escape-time.md. Run with signed_pade.py alongside."""
from fractions import Fraction as Q
from math import gcd
from signed_pade import log_bounds


def precise_log(x):
    # Extra terms are needed to certify the 83-bit denominator.
    z = Q(x-1, x+1)
    lower = sum(2*z**k/k for k in range(1, 257, 2))
    return lower, lower + 2*z**257/(257*(1-z*z))


def check():
    lo, hi = precise_log(2)
    l3, h3 = precise_log(3)
    assert 1 < l3 and h3 < 2
    exponent = Q(".18737")
    L = 16384
    n_lower = 49 + exponent*L
    kappa = Q("4.13")
    assert (1+kappa)*exponent < 1
    assert (1+kappa)*(50 + exponent*L)-L < -350
    assert kappa*n_lower > 6025
    assert 50 + exponent*2000000 < Q(".1874")*2000000
    assert n_lower > 3100
    assert 8*(L+20) < 2**3100 and exponent*lo*(L+20) > 1
    assert 4*800*2**111 < 2**350
    print("Spacing, power-sum precision and time margins passed")

    A, B = 3473229337418774934657366, 5504938256213345873657899
    assert gcd(A, B) == 1
    assert Q(A, B)-Q(1, B*B) < lo/h3 < hi/l3 < Q(A, B)+Q(1, B*B)
    assert 256*B < 2**3100
    w = Q(1, 2**35)
    drift = Q(1, 2**350)
    assert B*(w-2*(Q(1, B)+drift))-2 > B*w/2
    assert w/512 > Q(1, 2**45)
    assert 7*w < Q(1, 2**30)
    assert (w-drift)/2 > Q(1, 2**37)
    print("Four disjoint pools, occupancy and separation passed")

    beta = Q(".36908")
    H = Q("2.03064")
    assert 1-lo/h3 < beta
    assert 4 - (16+6*log_bounds(6)[0]/hi)/16 < H
    assert 4*exponent > H*beta
    gap = 4*(exponent*L+4) - H*(beta*(L+10)+1)
    assert gap > 6
    print("Entropy margin at the cutoff is",gap,"bits and increases with log height")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    check()
