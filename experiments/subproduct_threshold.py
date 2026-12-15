"""Exact auxiliary checks for research/Subproduct-threshold.md."""
from fractions import Fraction as F
from math import gcd


def ln_bounds(x):
    z = F(x-1, x+1)
    partial = 2*sum(z**(2*j+1)/(2*j+1) for j in range(90))
    return partial, partial+2*z**181/(181*(1-z*z))


def check():
    a, b = 630118245525664765, 397560349370386783
    l2, h2 = ln_bounds(2)
    l3, h3 = ln_bounds(3)
    assert gcd(a, b) == 1 and 10**16 < b and 4*b < 1 << 127
    eps = F(1, 2*10**16)
    assert -eps < b*l3/h2-a < b*h3/l2-a < eps
    assert 4*30**6*3**6 < 3*10**12
    assert 3*10**12*40 < F(10**16-1, 2) and l2 > F(1, 2)
    for d in range(2, 128):
        j = (3**d).bit_length()
        n = 1 << (j-d)
        assert (1 << j) - 3**d > n-1
        if d <= 9:
            base, mod = 2**d-1, 2**j
            hits = []
            for e in range(1, n, 2):
                x = start = pow(base, e, mod)
                for k in range(1, j+1):
                    x = (3*x+1)//2 if x & 1 else x//2
                    if x < start:
                        assert k == j
                        hits.append(e)
                        break
            assert len(hits) == 1
            print('depth', d, 'first step', j, 'threshold', n-1, 'target label', hits[0])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check()
