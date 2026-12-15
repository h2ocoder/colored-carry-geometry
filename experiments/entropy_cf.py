"""A finite bridge for Collatz periods with 4096 <= log2(n) <= 4*10**6.

Use Python 3.9+ with assertions enabled. Only the standard library is used.
The heuristic continued-fraction search is separate from the exact tests.
"""
from decimal import Decimal as D, localcontext, ROUND_CEILING, ROUND_FLOOR
from fractions import Fraction as Q
from functools import cache


def sums(places, down):
    """Numerator and denominator enclosures for two truncated atanh sums."""
    with localcontext() as ctx:
        ctx.prec = places
        ctx.Emax = 99_999_999
        ctx.Emin = -ctx.Emax
        ctx.rounding = ROUND_FLOOR if down else ROUND_CEILING
        m = (places * 3 // 5).bit_length()
        powers = [[D(d*d)] for d in (7, 17)]
        for a in powers:
            for _ in range(m):
                a.append(a[-1] * a[-1])
            # The lower bound certifies each omitted tail is < 10**(-places).
            assert a[-1] > D(10)**places

        def block(j, k):
            # For r=2**k consecutive terms beginning at j, return
            # Q=product(2*i+1) and the two sums of Q*d**(2*(j+r-1-i))/(2*i+1).
            if k == 3:
                a, b, c = 1, 0, 0
                for w in range(2*j + 1, 2*j + 17, 2):
                    a, b, c = a*w, b*49*w + a, c*289*w + a
                return D(a), D(b), D(c)
            k -= 1
            a, b, c = block(j, k)
            u, v, w = block(j + (1 << k), k)
            return (a*u, b*u*powers[0][k] + v*a, c*u*powers[1][k] + w*a)

        q, v, w = block(0, m)
        x, y = powers[0][m], powers[1][m]
        return v*7, q*x, w*17, q*y


@cache
def pow10(k):
    return 10**k


def decint(s):
    # Exact decimal-to-integer conversion with small leaves.
    if len(s) < 600:
        return int(s)
    k = len(s)//2
    return decint(s[:-k])*pow10(k) + decint(s[-k:])


def log_ratio(places):
    """Return integers l,u,d with l/d <= log_3(2) <= u/d."""
    lo = sums(places, True)
    hi = sums(places, False)
    with localcontext() as ctx:
        ctx.prec = places
        ctx.Emax = 99_999_999
        ctx.Emin = -ctx.Emax
        ctx.rounding = ROUND_FLOOR
        a, b = lo[0]/hi[1], lo[2]/hi[3]
        v, z = 2*a + b, 3*a + 2*b
        ctx.rounding = ROUND_CEILING
        tail = D('1e-' + str(places))
        A, B = hi[0]/lo[1] + tail, hi[2]/lo[3] + tail
        V, Z = 2*A + B, 3*A + 2*B
        upper = V/z
        ctx.rounding = ROUND_FLOOR
        lower = v/Z

    def numerator(bound):
        s = format(bound, 'f')
        assert s.startswith('0.') and len(s) == places + 2
        return decint(s[2:])

    return numerator(lower), numerator(upper), pow10(places)


def search_pair(a, b, t):
    # Fast heuristic to generate a near-convergent and a Bezout certificate.
    # Use the leading half for a smaller fraction, then approximate its residual.
    excess = b.bit_length() - 2*t - 56
    if excess > 0:
        a, b = a >> excess, b >> excess
    if t <= 500:
        x, y, r, q = 0, 1, 1, 0
        while y.bit_length() <= t:
            h, remainder = divmod(b, a)
            a, b = remainder, a
            x, r = h*x + r, x
            y, q = h*y + q, y
        return x, y, r, q
    x, y, r, q = search_pair(a, b, t//2)
    v, w = a*y - b*x, b*r - a*q
    if w < 0:
        v, w = -v, -w
    if v < 0:
        r, q, v = -r, -q, -v
    assert v < w
    X, Y, R, S = search_pair(v, w, t - y.bit_length() + 1)
    return x*Y + r*X, y*Y + q*X, x*S + r*R, y*S + q*R


def check_fraction(a, b, d, target):
    # Truncating all three integers to leading bits preserves enclosure
    # after expanding both numerators outward by one, since 0 < a <= b < d.
    cut = max(0, d.bit_length() - 2*target - 64)
    den = d >> cut
    lo, hi = (a >> cut) - 1, (b >> cut) + 1
    x, y, r, q = search_pair(lo, den, target)
    assert y > 0 and abs(x*q - r*y) == 1
    # Exact integer proof that |log_3(2) - x/y| < 2/y**2.
    assert max(x*den - lo*y, hi*y - x*den)*y < 2*den
    return y.bit_length()


def main():
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    places = 2_440_000
    end = 4_000_000
    a, b, d = log_ratio(places)
    assert 0 < a <= b < d and b-a < 1000
    assert Q(390, 1000) < 39*(1-Q(b, d))-14
    assert 39*(1-Q(a, d))-14 < Q(394, 1000)
    rate = Q(394, 1000)
    assert rate*Q(5, 2) < 1
    assert rate*(Q(5, 2)*4096 + 13) + 39 < 4096 - 13
    print('log_3(2) enclosure width', b-a, 'units of 10^(-2440000)')
    print('Coverage in log2(n) and bit length of the checked denominator')
    j = 4096
    while j < end:
        h = check_fraction(a, b, d, min(j*147//100, end+60))
        # For j <= log2(n) <= h-3 we have 4n <= y < n^(3/2).
        assert h-3 > j and 2*h <= 3*j
        print(j, h-3, h)
        j = h-3
    print('All covered periods have m < n^(5/2).')
    print('For W <= 0.390, the one-term count contradicts N >= n/8192.')


if __name__ == '__main__':
    main()
