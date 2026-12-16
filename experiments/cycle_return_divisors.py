"""Finite checks for research/Cycle-return-divisors.md."""
from fractions import Fraction as F
from math import gcd, lcm, isqrt
from cycle_product_band import log_bounds


def run_checks():
    # x_j + 1 = 3^j 2^(L-j+1) w. All consecutive exponents are 1.
    # The test integers include the full and partial least common multiples.
    total = 0
    for length in range(1, 53):
        for w in (1, 3, 5, 7, 11, 15, 29):
            xs = [3**j*(w << (length-j+1))-1 for j in range(length)]
            assert all(2*y == 3*x+1 for x, y in zip(xs, xs[1:]))
            for A in (lcm(*xs), lcm(*xs[::2]), lcm(*xs[1::3]),
                      lcm(*xs[::5]), 2**(2*length)-3**length):
                Z = A.bit_length()
                hits = sum(A % x == 0 for x in xs)
                assert (hits*1000)**2 < 1806**2*Z
                common = 1
                for x in xs:
                    common *= gcd(A, x)
                # Coarser integer upper bound using log2(A)<Z.
                extra = 1+isqrt((2*1585*Z)//1000)
                assert common <= A << (extra*(length-1))
                total += 1
    return total


def check():
    bits = 256
    a, b = log_bounds(5, bits)
    c, d = log_bounds(3, bits)
    scale = 1 << (bits-1)
    assert F(5849,10000) < F(a,d) < F(b,c) < F(585,1000)
    k = F(1806,1000)
    B = F(5849,10000)
    A = F(1585,1000)
    assert k*k > 2*A and ((1+B/2)*k-1/k)**2 > 2*A
    assert k*k > 2*A and (1+B/2)*k > 1/k and F(3) > (F(585,1000)*k/2)**2

    m0 = 1 << 71
    s0, N0 = 72057431991, 114208327604
    assert gcd(s0,N0) == 1 and N0 % 2 == 0
    r = F(128,1000)
    c4 = F(3*m0+1, 4*m0)
    threshold = F(238,1000)
    assert max(F(2,3)**4,c4**5) < threshold < min(F(2,3)**3,c4**4)
    # On [0,r] all eight terms exceed the threshold.
    assert (min(F(2,3)**3,c4**4)/threshold)**r.denominator > 1 << r.numerator
    coeff = sum(F(2,3)**j+c4**(j+1) for j in range(4))
    x = F(91509,100000)
    assert x**r.denominator * (1 << r.numerator) < 1
    for g in (1, 2):
        s, N = g*s0, g*N0
        mu_lo = F((N-s)*c-s*b, s*scale)
        mu_hi = F((N-s)*d-s*a, s*scale)
        assert 3*m0*mu_lo > F(54174,100000) and 0 < s*mu_hi < 1
        val = threshold*(1-8*r)+coeff*((1-x)*scale/c+F(1,s0)+3*s*mu_hi)
        assert val < F(541,1000)
        q = 2*s-N
        # E > q/(1+k sqrt(N0)), using integer interval arithmetic.
        assert (q-49000*g)**2 > (49000*g*k)**2*N0 and q>49000*g
        print('s',s,'at least',int(r*s)+1,'negative states,',
              'size-only test above',49000*g,'nondivisors')
    print('Common-divisor tests on one-runs:', run_checks())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
