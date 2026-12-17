"""Exact witness for Gaps-obstruction.md. Python standard library."""
from math import gcd


def witness():
    s, b, m = 15601, 4563, 129088991
    N = s + 2*b
    D = (1 << N)-3**s
    ell = pow(N, -1, s)
    assert (N, ell) == (24727, 665)
    # Start with a delay at each odd phase below b. Remove twenty.
    remove = {9666, 9321, 6285, 7755, 9598, 1115, 3614, 11413,
              10415, 4117, 12487, 7837, 15311, 1214, 5095,
              12340, 7009, 8880, 13058, 18}
    A = []
    for j in range(s+1):
        k, n = divmod(j*b, s)
        if j in remove:
            assert n < b and n % 2
        A.append(j+2*k-2*(n < b and n % 2 and j not in remove))
    w = [v-u for u, v in zip(A, A[1:])]
    assert set(w) == {1, 3} and sum(w) == N
    C = 0
    for u in A[:-1]:
        C = 3*C + (1 << u)
    assert gcd(C, D) == 1 and D > 0
    assert 0 < ((m*D-C) << 29) < D
    print('steps, halvings, denominator bits', s, N, D.bit_length())
    x = y = m
    for i in range(8):
        x, r = divmod(3*x+1, 1 << w[i])
        y, t = divmod((y << w[-1-i])-1, 3)
        assert r == t == 0 and min(x, y) > m and gcd(x*y, 6) == 1
    print('integer exterior', y, m, x)
    z = [C]
    for a in w:
        c, r = divmod(3*z[-1]+D, 1 << a)
        assert not r and gcd(c, 6) == 1
        z.append(c)
    assert z.pop() == C and min(z[1:]) > C
    assert max(z) < 6*C and D.bit_length() == 24712
    print('peak/minimum smaller than', max(z)//C+1)
    return s, N, D, ell, w, z, A


def main():
    s, N, D, ell, w, z, A = witness()
    lifts = A[:-1]+[a+N for a in A]
    for r in (1, 2, 3):
        t = r*ell % s
        count = peak = zpeak = 0
        margin = zmargin = s**5
        for j in range(s):
            d = lifts[j+t]-A[j]-t*N//s
            count += d != 0
            gap = z[(j+t) % s]-z[j]
            assert gap and ((gap > 0) == (d <= 0))
            signed = (z[(j+t) % s] << max(d, 0)) - (z[j] << max(-d, 0))
            assert signed > 0
            pp = signed & -signed
            u = signed
            while u % 3 == 0:
                pp *= 3
                u //= 3
            zpeak = max(zpeak, pp)
            zmargin = min(zmargin, signed//(pp*D))
            assert signed > pp*D
            gap = abs(gap)
            p = gap & -gap
            u = gap
            while u % 3 == 0:
                p *= 3
                u //= 3
            peak = max(peak, p)
            assert gap > p*D
            margin = min(margin, gap//(p*D))
        print('multiple, mismatches, max P and floor min Q for B then Z',
              r, count, peak, margin, zpeak, zmargin)
        assert margin == [0, 199193, 22, 199264][r]
        assert zmargin == [0, 11470, 22, 34409][r]
        assert count == [0, s, 4523, s][r] and peak == 1728
    # A later multiple fails even with only the first 100 shared steps.
    t = 4*ell % s
    k = next(j for j in range(s-t-100)
             if w[j:j+100] == w[j+t:j+t+100])
    assert (k, k+t) == (19, 2679)
    assert abs(z[k]-z[k+t]) < D << (1+A[k+100]-A[k])
    print('multiple 4 fails at', k, k+t)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
